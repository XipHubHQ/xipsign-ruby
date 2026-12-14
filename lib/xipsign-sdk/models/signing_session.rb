=begin
XipSign API

API version: 2026-09-26

=end

require 'date'
require 'time'

module XipSignSdk
  class SigningSession < ApiModelBase
    attr_accessor :id

    attr_accessor :envelope_id

    attr_accessor :recipient_id

    attr_accessor :origin

    attr_accessor :embed_url

    attr_accessor :expires_at

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'id' => :'id',
        :'envelope_id' => :'envelope_id',
        :'recipient_id' => :'recipient_id',
        :'origin' => :'origin',
        :'embed_url' => :'embed_url',
        :'expires_at' => :'expires_at'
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
        :'id' => :'String',
        :'envelope_id' => :'String',
        :'recipient_id' => :'String',
        :'origin' => :'String',
        :'embed_url' => :'String',
        :'expires_at' => :'Time'
      }
    end

    # List of attributes with nullable: true
    def self.openapi_nullable
      Set.new([
        :'embed_url',
      ])
    end

    # @param [Hash] attributes
    def initialize(attributes = {})
      fail ArgumentError, 'SigningSession takes a Hash.' unless attributes.is_a?(Hash)

      attributes = attributes.each_with_object({}) do |(k, v), h|
        unless self.class.acceptable_attribute_map.key?(k.to_sym)
          fail ArgumentError, "`#{k}` isn't a member of SigningSession."
        end

        h[k.to_sym] = v
      end

      if attributes.key?(:'id')
        self.id = attributes[:'id']
      else
        self.id = nil
      end

      if attributes.key?(:'envelope_id')
        self.envelope_id = attributes[:'envelope_id']
      else
        self.envelope_id = nil
      end

      if attributes.key?(:'recipient_id')
        self.recipient_id = attributes[:'recipient_id']
      else
        self.recipient_id = nil
      end

      if attributes.key?(:'origin')
        self.origin = attributes[:'origin']
      else
        self.origin = nil
      end

      if attributes.key?(:'embed_url')
        self.embed_url = attributes[:'embed_url']
      else
        fail ArgumentError, 'SigningSession needs embed_url.'
      end

      if attributes.key?(:'expires_at')
        self.expires_at = attributes[:'expires_at']
      else
        self.expires_at = nil
      end
    end

    # Refuses nil.
    def id=(id)
      fail ArgumentError, 'SigningSession needs id.' if id.nil?

      @id = id
    end

    # Refuses nil.
    def envelope_id=(envelope_id)
      fail ArgumentError, 'SigningSession needs envelope_id.' if envelope_id.nil?

      @envelope_id = envelope_id
    end

    # Refuses nil.
    def recipient_id=(recipient_id)
      fail ArgumentError, 'SigningSession needs recipient_id.' if recipient_id.nil?

      @recipient_id = recipient_id
    end

    # Refuses nil.
    def origin=(origin)
      fail ArgumentError, 'SigningSession needs origin.' if origin.nil?

      @origin = origin
    end

    # Refuses nil.
    def expires_at=(expires_at)
      fail ArgumentError, 'SigningSession needs expires_at.' if expires_at.nil?

      @expires_at = expires_at
    end

    # Checks equality by comparing each attribute.
    def ==(o)
      return true if self.equal?(o)
      self.class == o.class &&
          id == o.id &&
          envelope_id == o.envelope_id &&
          recipient_id == o.recipient_id &&
          origin == o.origin &&
          embed_url == o.embed_url &&
          expires_at == o.expires_at
    end

    def eql?(o)
      self == o
    end

    # Calculates hash code according to all attributes.
    def hash
      [id, envelope_id, recipient_id, origin, embed_url, expires_at].hash
    end

    # @param [Hash] attributes
    # @return [Object, nil] the model, or nil where attributes is no Hash
    def self.build_from_hash(attributes)
      return nil unless attributes.is_a?(Hash)
      attributes = attributes.transform_keys(&:to_sym)
      transformed_hash = {}
      openapi_types.each_pair do |key, type|
        if attributes.key?(attribute_map[key]) && attributes[attribute_map[key]].nil?
          transformed_hash["#{key}"] = nil
        elsif type =~ /\AArray<(.*)>/i
          # A list member that isn't a list is left out.
          if attributes[attribute_map[key]].is_a?(Array)
            transformed_hash["#{key}"] = attributes[attribute_map[key]].map { |v| _deserialize($1, v) }
          end
        elsif !attributes[attribute_map[key]].nil?
          transformed_hash["#{key}"] = _deserialize(type, attributes[attribute_map[key]])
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
