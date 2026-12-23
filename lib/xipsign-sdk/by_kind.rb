# frozen_string_literal: true

require 'json'

module XipSignSdk
  # A value that is one of several kinds, each with members of its own, as what a signing request
  # shows as filled in is. A known kind is held to its own members, which the readers give. A kind the
  # API adds later is handed on as it came: kind names it, and answered holds its members.
  module ByKind
    # The value as the answer gave it, each member by its name in the API, or nil on a value you made
    # yourself. Its keys are Symbols, as to_hash's are, and each read is a copy of its own.
    #
    # @return [Hash, nil]
    def answered
      @answered && JSON.parse(@answered, symbolize_names: true)
    end

    # For a kind the SDK doesn't know, every member it came with, so that to_hash, and a print of the
    # value, leave none out.
    def to_hash
      came = answered
      return super if came.nil? || self.class.kinds.key?(came[:kind])

      super.merge(came)
    end

    # Two values of a kind the SDK doesn't know are alike where every member of theirs is.
    def ==(other)
      super && (self.class.kinds.key?(kind) || answered == other.answered)
    end

    # Keeps the value as it came, and reads of it its kind and a known kind's own members, refusing a
    # known kind that lacks one.
    module Reading
      def build_from_hash(attributes)
        return nil unless attributes.is_a?(Hash)

        came = attributes.transform_keys(&:to_s)
        kind = came['kind']
        raise TypeError unless kind.is_a?(String)

        own = kinds.fetch(kind, [])
        raise TypeError if own.any? { |name| came[name].nil? }

        value = super(came.slice('kind', *own))
        value.instance_variable_set(:@answered, JSON.generate(came))
        value
      end
    end
  end

  SigningRequestFilledInnerValue.prepend(ByKind)
  SigningRequestFilledInnerValue.singleton_class.prepend(ByKind::Reading)

  private_constant :ByKind
end
