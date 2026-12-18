# frozen_string_literal: true

require 'json'
require 'openssl'

module XipSignSdk
  # What verify_webhook raises for a request it doesn't take.
  class WebhookVerificationError < StandardError
    # @return [Symbol] why: :secret_invalid, :tolerance_invalid, :headers_missing,
    #   :timestamp_invalid, :timestamp_outside_tolerance, :body_invalid or :signature_mismatch
    attr_reader :reason

    def initialize(reason)
      super("XipSign couldn't verify this webhook. Don't act on it.")
      @reason = reason
    end
  end

  # Checks that a webhook's request came from XipSign, by its Standard Webhooks signature, and
  # answers its event. Take each event once: XipSign sends one that isn't taken again, with the same
  # webhook-id.
  #
  # @param body [String] the request's body, byte for byte as it came
  # @param headers [Hash, #[]] the request's headers, a Hash's names in any case
  # @param secret [String, Array<String>] the webhook's signing secret, or each of its active secrets
  # @param tolerance_seconds [Numeric] how far webhook-timestamp may be from now, either way
  # @return [XipSignSdk::WebhookEvent]
  # @raise [XipSignSdk::WebhookVerificationError]
  def self.verify_webhook(body, headers, secret, tolerance_seconds: WEBHOOK_TOLERANCE_SECONDS)
    Webhook.verify(body, headers, secret, tolerance_seconds)
  end

  # What verify_webhook does, written out so that no name of it is the SDK's to use.
  module Webhook
    class << self
      def verify(body, headers, secret, tolerance_seconds)
        keys = keys_of(secret)
        refuse(:tolerance_invalid) unless (0...Float::INFINITY).cover?(tolerance_seconds)

        id, timestamp, signature = %w[webhook-id webhook-timestamp webhook-signature].map do |name|
          header(headers, name)
        end
        refuse(:headers_missing) if [id, timestamp, signature].any?(&:empty?)
        refuse(:timestamp_invalid) unless timestamp.match?(/\A[0-9]+\z/)
        refuse(:timestamp_outside_tolerance) if (Time.now.to_i - timestamp.to_i).abs > tolerance_seconds
        refuse(:body_invalid) unless body.is_a?(String)
        refuse(:signature_mismatch) unless signed?(keys, [id.b, timestamp.b, body.b].join('.'), signature)

        event(body)
      end

      private

      def refuse(reason)
        raise WebhookVerificationError.new(reason), cause: nil
      end

      def keys_of(secret)
        secrets = Array(secret)
        refuse(:secret_invalid) if secrets.empty?

        secrets.map do |held|
          refuse(:secret_invalid) unless held.is_a?(String) && held.start_with?('whsec_')

          key = decoded(held.delete_prefix('whsec_'))
          refuse(:secret_invalid) if key.empty?
          key
        end
      end

      def decoded(text)
        text.unpack1('m0')
      rescue ArgumentError
        refuse(:secret_invalid)
      end

      def header(headers, name)
        values = if headers.is_a?(Hash)
                   headers.select { |key, _| key.to_s.b.casecmp?(name) }.sort_by { |key, _| key.to_s }.map { |_, v| v }
                 else
                   [headers && headers[name]]
                 end
        # As bytes, since a header that is no UTF-8 is refused like any other that is wrong.
        values.flatten.compact.map { |value| value.to_s.b }.join(' ')
      end

      def signed?(keys, content, signature)
        expected = keys.map { |key| [OpenSSL::HMAC.digest('SHA256', key, content)].pack('m0') }
        signature.split.any? do |entry|
          version, given = entry.split(',', 2)
          version == 'v1' && expected.any? { |mac| OpenSSL.secure_compare(mac, given.to_s) }
        end
      end

      def event(body)
        WebhookEvent.build_from_hash(JSON.parse(body.dup.force_encoding(Encoding::UTF_8))) || refuse(:body_invalid)
      rescue WebhookVerificationError
        raise
      rescue StandardError
        refuse(:body_invalid)
      end
    end
  end

  private_constant :Webhook
end
