=begin
XipSign API

API version: 2026-09-26

=end

require 'date'
require 'time'

module XipSignSdk
  class SealedCopyDownload < ApiModelBase
    attr_accessor :size_bytes

    attr_accessor :sha256

    attr_accessor :sealed_at

    attr_accessor :url

    attr_accessor :expires_at

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'size_bytes' => :'size_bytes',
        :'sha256' => :'sha256',
        :'sealed_at' => :'sealed_at',
        :'url' => :'url',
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
        :'size_bytes' => :'Integer',
        :'sha256' => :'String',
        :'sealed_at' => :'Time',
        :'url' => :'String',
        :'expires_at' => :'Time'
      }
    end

    # List of attributes with nullable: true
    def self.openapi_nullable
      Set.new([
      ])
    end

    # @param [Hash] attributes
    def initialize(attributes = {})
      fail ArgumentError, 'SealedCopyDownload takes a Hash.' unless attributes.is_a?(Hash)

      attributes = attributes.each_with_object({}) do |(k, v), h|
        unless self.class.acceptable_attribute_map.key?(k.to_sym)
          fail ArgumentError, "`#{k}` isn't a member of SealedCopyDownload."
        end

        h[k.to_sym] = v
      end

      if attributes.key?(:'size_bytes')
        self.size_bytes = attributes[:'size_bytes']
      else
        self.size_bytes = nil
      end

      if attributes.key?(:'sha256')
        self.sha256 = attributes[:'sha256']
      else
        self.sha256 = nil
      end

      if attributes.key?(:'sealed_at')
        self.sealed_at = attributes[:'sealed_at']
      else
        self.sealed_at = nil
      end

      if attributes.key?(:'url')
        self.url = attributes[:'url']
      else
        self.url = nil
      end

      if attributes.key?(:'expires_at')
        self.expires_at = attributes[:'expires_at']
      else
        self.expires_at = nil
      end
    end

    # Refuses nil.
    def size_bytes=(size_bytes)
      fail ArgumentError, 'SealedCopyDownload needs size_bytes.' if size_bytes.nil?

      @size_bytes = size_bytes
    end

    # Refuses nil.
    def sha256=(sha256)
      fail ArgumentError, 'SealedCopyDownload needs sha256.' if sha256.nil?

      @sha256 = sha256
    end

    # Refuses nil.
    def sealed_at=(sealed_at)
      fail ArgumentError, 'SealedCopyDownload needs sealed_at.' if sealed_at.nil?

      @sealed_at = sealed_at
    end

    # Refuses nil.
    def url=(url)
      fail ArgumentError, 'SealedCopyDownload needs url.' if url.nil?

      @url = url
    end

    # Refuses nil.
    def expires_at=(expires_at)
      fail ArgumentError, 'SealedCopyDownload needs expires_at.' if expires_at.nil?

      @expires_at = expires_at
    end

    # Checks equality by comparing each attribute.
    def ==(o)
      return true if self.equal?(o)
      self.class == o.class &&
          size_bytes == o.size_bytes &&
          sha256 == o.sha256 &&
          sealed_at == o.sealed_at &&
          url == o.url &&
          expires_at == o.expires_at
    end

    def eql?(o)
      self == o
    end

    # Calculates hash code according to all attributes.
    def hash
      [size_bytes, sha256, sealed_at, url, expires_at].hash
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
