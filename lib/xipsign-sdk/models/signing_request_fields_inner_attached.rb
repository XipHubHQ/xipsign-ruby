=begin
XipSign API

API version: 2026-09-26

=end

require 'date'
require 'time'

module XipSignSdk
  class SigningRequestFieldsInnerAttached < ApiModelBase
    attr_accessor :sha256

    attr_accessor :name

    attr_accessor :pages

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'sha256' => :'sha256',
        :'name' => :'name',
        :'pages' => :'pages'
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
        :'sha256' => :'String',
        :'name' => :'String',
        :'pages' => :'Integer'
      }
    end

    # List of attributes with nullable: true
    def self.openapi_nullable
      Set.new([
      ])
    end

    # @param [Hash] attributes
    def initialize(attributes = {})
      fail ArgumentError, 'SigningRequestFieldsInnerAttached takes a Hash.' unless attributes.is_a?(Hash)

      attributes = attributes.each_with_object({}) do |(k, v), h|
        unless self.class.acceptable_attribute_map.key?(k.to_sym)
          fail ArgumentError, "`#{k}` isn't a member of SigningRequestFieldsInnerAttached."
        end

        h[k.to_sym] = v
      end

      if attributes.key?(:'sha256')
        self.sha256 = attributes[:'sha256']
      else
        self.sha256 = nil
      end

      if attributes.key?(:'name')
        self.name = attributes[:'name']
      else
        self.name = nil
      end

      if attributes.key?(:'pages')
        self.pages = attributes[:'pages']
      else
        self.pages = nil
      end
    end

    # Refuses nil.
    def sha256=(sha256)
      fail ArgumentError, 'SigningRequestFieldsInnerAttached needs sha256.' if sha256.nil?

      @sha256 = sha256
    end

    # Refuses nil.
    def name=(name)
      fail ArgumentError, 'SigningRequestFieldsInnerAttached needs name.' if name.nil?

      @name = name
    end

    # Refuses nil.
    def pages=(pages)
      fail ArgumentError, 'SigningRequestFieldsInnerAttached needs pages.' if pages.nil?

      @pages = pages
    end

    # Checks equality by comparing each attribute.
    def ==(o)
      return true if self.equal?(o)
      self.class == o.class &&
          sha256 == o.sha256 &&
          name == o.name &&
          pages == o.pages
    end

    def eql?(o)
      self == o
    end

    # Calculates hash code according to all attributes.
    def hash
      [sha256, name, pages].hash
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
