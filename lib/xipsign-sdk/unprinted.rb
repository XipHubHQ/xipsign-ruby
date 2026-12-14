# frozen_string_literal: true

module XipSignSdk
  # An address that is its own credential, the sealed copy's url, a signing session's embed_url and
  # a draft's prepare_url, reads or opens what it names with no key, so inspect and to_s, which p, pp
  # and puts use, print it as *. to_hash and to_json keep it, and so does a logger that writes JSON.
  module Unprinted
    ADDRESSES = %w[url embed_url prepare_url].freeze

    def inspect
      "#<#{self.class.name} #{Unprinted.hidden(to_hash)}>"
    end

    alias to_s inspect

    # Without this, Ruby's JSON would write what to_s gives, and the address would be lost.
    def to_json(*args)
      to_hash.to_json(*args)
    end

    def self.hidden(value)
      case value
      when Hash then value.to_h { |name, held| [name, ADDRESSES.include?(name.to_s) ? '*' : hidden(held)] }
      when Array then value.map { |held| hidden(held) }
      else value
      end
    end
  end

  [SealedCopyDownload, SigningSession, DraftCreated].each { |model| model.prepend(Unprinted) }

  private_constant :Unprinted
end
