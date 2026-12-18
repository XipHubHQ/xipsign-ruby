# frozen_string_literal: true

# verify_webhook, held to testdata/webhooks.json's cases: each is taken, answering its event, or
# refused for the reason it gives.

require 'test_helper'
require 'minitest/mock'

class WebhookTest < Minitest::Test
  CASES = JSON.parse(File.read(File.expand_path('../testdata/webhooks.json', __dir__), encoding: 'UTF-8'))['cases']

  def test_there_are_cases_of_both_kinds
    assert CASES.any? { |one| one.key?('event') }
    assert CASES.any? { |one| one.key?('reason') }
  end

  CASES.each_with_index do |one, index|
    define_method("test_case_#{index}_#{one['name'].gsub(/[^A-Za-z0-9]+/, '_')}") do
      secrets = one['secrets'].size == 1 ? one['secrets'].first : one['secrets']
      options = one.key?('tolerance_seconds') ? { tolerance_seconds: one['tolerance_seconds'] } : {}
      verify = -> { XipSignSdk.verify_webhook(one['body'], one['headers'], secrets, **options) }

      Time.stub(:now, Time.at(one['now'])) do
        if one.key?('reason')
          error = assert_raises(XipSignSdk::WebhookVerificationError) { verify.call }

          assert_equal one['reason'].to_sym, error.reason
          assert_nil error.cause
        else
          event = verify.call

          assert_instance_of XipSignSdk::WebhookEvent, event
          assert_equal one['event'], { 'id' => event.id, 'type' => event.type }
        end
      end
    end
  end

  def test_the_headers_are_read_in_any_case_and_as_a_request_gives_them
    one = CASES.find { |held| held.key?('event') }
    shouted = one['headers'].to_h { |name, value| [name.upcase, value] }
    request = Struct.new(:held) { def [](name) = held[name] }.new(one['headers'])

    Time.stub(:now, Time.at(one['now'])) do
      [shouted, request].each do |headers|
        event = XipSignSdk.verify_webhook(one['body'], headers, one['secrets'].first)

        assert_equal one['event']['id'], event.id
      end
    end
  end

  def test_a_signed_event_with_a_member_of_another_json_type_is_refused
    one = CASES.find { |held| held.key?('event') }
    body = one['body'].sub(/"size_bytes":(\d+)/, '"size_bytes":"\1"')
    refute_equal one['body'], body
    key = one['secrets'].first.delete_prefix('whsec_').unpack1('m0')
    content = [one['headers']['webhook-id'], one['headers']['webhook-timestamp'], body].join('.')
    headers = one['headers'].merge('webhook-signature' => "v1,#{[OpenSSL::HMAC.digest('SHA256', key, content)].pack('m0')}")

    Time.stub(:now, Time.at(one['now'])) do
      error = assert_raises(XipSignSdk::WebhookVerificationError) do
        XipSignSdk.verify_webhook(body, headers, one['secrets'].first)
      end

      assert_equal :body_invalid, error.reason
    end
  end

  def test_a_header_that_is_no_utf8_is_refused_like_any_other
    one = CASES.find { |held| held.key?('event') }
    {
      'webhook-id' => :signature_mismatch,
      'webhook-timestamp' => :timestamp_invalid,
      'webhook-signature' => :signature_mismatch
    }.each do |name, reason|
      headers = one['headers'].merge(name => "v1,\xff")

      Time.stub(:now, Time.at(one['now'])) do
        error = assert_raises(XipSignSdk::WebhookVerificationError, name) do
          XipSignSdk.verify_webhook(one['body'], headers, one['secrets'].first)
        end

        assert_equal reason, error.reason, name
      end
    end
  end

  def test_a_refusal_holds_neither_the_secret_nor_the_body
    one = CASES.find { |held| held['reason'] == 'signature_mismatch' }

    Time.stub(:now, Time.at(one['now'])) do
      error = assert_raises(XipSignSdk::WebhookVerificationError) do
        XipSignSdk.verify_webhook(one['body'], one['headers'], one['secrets'].first)
      end

      shown = [error.message, error.inspect, error.full_message(highlight: false)].join
      assert_equal "XipSign couldn't verify this webhook. Don't act on it.", error.message
      refute_includes shown, one['secrets'].first
      refute_includes shown, 'Closing agreement'
    end
  end
end
