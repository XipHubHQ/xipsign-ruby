# frozen_string_literal: true

module XipSignSdk
  # The address of a sealed copy, a signing session, a draft's preparing page or a signing request's
  # document is its own credential, which reads or opens what it names with no key, and so is a new
  # webhook's signing secret, so inspect and to_s, which p, pp and puts use, print it as *. to_hash,
  # to_json and to_yaml keep it, and so does whatever reads a model's instance variables itself, a
  # logger that writes JSON among them.
  module Unprinted
    # Each model that holds a credential, with the names it holds them under, in itself or in a model
    # it holds. A webhook's own url is where it is sent, and no credential.
    CREDENTIALS = {
      SealedCopyDownload => %w[url].freeze,
      SigningSession => %w[embed_url].freeze,
      DraftCreated => %w[prepare_url].freeze,
      SigningRequest => %w[url].freeze,
      SigningRequestDocumentsInner => %w[url].freeze,
      SigningRequestDocumentsInnerLink => %w[url].freeze,
      WebhookCreated => %w[secret].freeze
    }.freeze

    def inspect
      # By what the value is, so that a subclass of yours prints as its model does.
      names = CREDENTIALS.find { |model, _| is_a?(model) }.last
      "#<#{self.class.name} #{Unprinted.hidden(to_hash, names)}>"
    end

    alias to_s inspect

    # Without this, Ruby's JSON would write what to_s gives, and the credential would be lost.
    def to_json(*args)
      to_hash.to_json(*args)
    end

    def self.hidden(value, names)
      case value
      when Hash then value.to_h { |name, held| [name, names.include?(name.to_s) ? '*' : hidden(held, names)] }
      when Array then value.map { |held| hidden(held, names) }
      else value
      end
    end
  end

  Unprinted::CREDENTIALS.each_key { |model| model.prepend(Unprinted) }

  private_constant :Unprinted
end
