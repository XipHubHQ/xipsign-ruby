=begin
XipSign API

API version: 2026-09-26

=end

require 'date'
require 'time'

module XipSignSdk
  class SigningRequestDocumentsInner < ApiModelBase
    attr_accessor :id

    attr_accessor :name

    attr_accessor :content_type

    attr_accessor :size_bytes

    attr_accessor :sha256

    attr_accessor :link

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'id' => :'id',
        :'name' => :'name',
        :'content_type' => :'content_type',
        :'size_bytes' => :'size_bytes',
        :'sha256' => :'sha256',
        :'link' => :'link'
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
        :'name' => :'String',
        :'content_type' => :'String',
        :'size_bytes' => :'Integer',
        :'sha256' => :'String',
        :'link' => :'SigningRequestDocumentsInnerLink'
      }
    end

    # List of attributes with nullable: true
    def self.openapi_nullable
      Set.new([
      ])
    end

    # @param [Hash] attributes
    def initialize(attributes = {})
      fail ArgumentError, 'SigningRequestDocumentsInner takes a Hash.' unless attributes.is_a?(Hash)

      attributes = attributes.each_with_object({}) do |(k, v), h|
        unless self.class.acceptable_attribute_map.key?(k.to_sym)
          fail ArgumentError, "`#{k}` isn't a member of SigningRequestDocumentsInner."
        end

        h[k.to_sym] = v
      end

      if attributes.key?(:'id')
        self.id = attributes[:'id']
      else
        self.id = nil
      end

      if attributes.key?(:'name')
        self.name = attributes[:'name']
      else
        self.name = nil
      end

      if attributes.key?(:'content_type')
        self.content_type = attributes[:'content_type']
      else
        self.content_type = nil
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

      if attributes.key?(:'link')
        self.link = attributes[:'link']
      else
        self.link = nil
      end
    end

    # Refuses nil.
    def id=(id)
      fail ArgumentError, 'SigningRequestDocumentsInner needs id.' if id.nil?

      @id = id
    end

    # Refuses nil.
    def name=(name)
      fail ArgumentError, 'SigningRequestDocumentsInner needs name.' if name.nil?

      @name = name
    end

    # Refuses nil.
    def content_type=(content_type)
      fail ArgumentError, 'SigningRequestDocumentsInner needs content_type.' if content_type.nil?

      @content_type = content_type
    end

    # Refuses nil.
    def size_bytes=(size_bytes)
      fail ArgumentError, 'SigningRequestDocumentsInner needs size_bytes.' if size_bytes.nil?

      @size_bytes = size_bytes
    end

    # Refuses nil.
    def sha256=(sha256)
      fail ArgumentError, 'SigningRequestDocumentsInner needs sha256.' if sha256.nil?

      @sha256 = sha256
    end

    # Refuses nil.
    def link=(link)
      fail ArgumentError, 'SigningRequestDocumentsInner needs link.' if link.nil?

      @link = link
    end

    # Checks equality by comparing each attribute.
    def ==(o)
      return true if self.equal?(o)
      self.class == o.class &&
          id == o.id &&
          name == o.name &&
          content_type == o.content_type &&
          size_bytes == o.size_bytes &&
          sha256 == o.sha256 &&
          link == o.link
    end

    def eql?(o)
      self == o
    end

    # Calculates hash code according to all attributes.
    def hash
      [id, name, content_type, size_bytes, sha256, link].hash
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
