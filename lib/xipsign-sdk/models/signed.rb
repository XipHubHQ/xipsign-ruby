=begin
XipSign API

API version: 2026-09-26

=end

require 'date'
require 'time'

module XipSignSdk
  class Signed < ApiModelBase
    attr_accessor :recipient_status

    attr_accessor :envelope_status

    attr_accessor :signed_at

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'recipient_status' => :'recipient_status',
        :'envelope_status' => :'envelope_status',
        :'signed_at' => :'signed_at'
      }
    end

    # Returns attribute mapping this model knows about
    def self.acceptable_attribute_map
      attribute_map
    end

    # Returns all the JSON keys this model knows about
    def self.acceptable_attributes
      acceptable_attribute_map.values
    end

    # Attribute type mapping.
    def self.openapi_types
      {
        :'recipient_status' => :'String',
        :'envelope_status' => :'String',
        :'signed_at' => :'Time'
      }
    end

    # List of attributes with nullable: true
    def self.openapi_nullable
      Set.new([
      ])
    end

    # @param [Hash] attributes
    def initialize(attributes = {})
      fail ArgumentError, 'Signed takes a Hash.' unless attributes.is_a?(Hash)

      attributes = attributes.each_with_object({}) do |(k, v), h|
        unless self.class.acceptable_attribute_map.key?(k.to_sym)
          fail ArgumentError, "`#{k}` isn't a member of Signed."
        end

        h[k.to_sym] = v
      end

      if attributes.key?(:'recipient_status')
        self.recipient_status = attributes[:'recipient_status']
      else
        self.recipient_status = nil
      end

      if attributes.key?(:'envelope_status')
        self.envelope_status = attributes[:'envelope_status']
      else
        self.envelope_status = nil
      end

      if attributes.key?(:'signed_at')
        self.signed_at = attributes[:'signed_at']
      else
        self.signed_at = nil
      end
    end

    # Refuses nil.
    def recipient_status=(recipient_status)
      fail ArgumentError, 'Signed needs recipient_status.' if recipient_status.nil?

      @recipient_status = recipient_status
    end

    # Refuses nil.
    def envelope_status=(envelope_status)
      fail ArgumentError, 'Signed needs envelope_status.' if envelope_status.nil?

      @envelope_status = envelope_status
    end

    # Refuses nil.
    def signed_at=(signed_at)
      fail ArgumentError, 'Signed needs signed_at.' if signed_at.nil?

      @signed_at = signed_at
    end

    # Checks equality by comparing each attribute.
    def ==(o)
      return true if self.equal?(o)
      self.class == o.class &&
          recipient_status == o.recipient_status &&
          envelope_status == o.envelope_status &&
          signed_at == o.signed_at
    end

    def eql?(o)
      self == o
    end

    # Calculates hash code according to all attributes.
    def hash
      [recipient_status, envelope_status, signed_at].hash
    end

    # @param [Hash] attributes
    # @return [Object, nil] the model, or nil where attributes is no Hash
    def self.build_from_hash(attributes)
      return nil unless attributes.is_a?(Hash)
      attributes = attributes.transform_keys(&:to_sym)
      transformed_hash = {}
      openapi_types.each_pair do |key, type|
        if !attributes[attribute_map[key]].nil?
          transformed_hash["#{key}"] = _deserialize(type, attributes[attribute_map[key]])
        elsif attributes.key?(attribute_map[key])
          transformed_hash["#{key}"] = nil
        end
      end
      new(transformed_hash)
    end

    # @return [Hash]
    def to_hash
      hash = {}
      self.class.attribute_map.each_pair do |attr, param|
        value = self.send(attr)
        if value.nil?
          is_nullable = self.class.openapi_nullable.include?(attr)
          next if !is_nullable || (is_nullable && !instance_variable_defined?(:"@#{attr}"))
        end

        hash[param] = _to_hash(value)
      end
      hash
    end

  end

end
