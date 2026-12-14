=begin
XipSign API

API version: 2026-09-26

=end

require 'date'
require 'time'

module XipSignSdk
  class EnvelopeCreatedDocumentsInner < ApiModelBase
    attr_accessor :id

    attr_accessor :name

    attr_accessor :content_type

    attr_accessor :size_bytes

    attr_accessor :sha256

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'id' => :'id',
        :'name' => :'name',
        :'content_type' => :'content_type',
        :'size_bytes' => :'size_bytes',
        :'sha256' => :'sha256'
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
        :'sha256' => :'String'
      }
    end

    # List of attributes with nullable: true
    def self.openapi_nullable
      Set.new([
      ])
    end

    # @param [Hash] attributes
    def initialize(attributes = {})
      fail ArgumentError, 'EnvelopeCreatedDocumentsInner takes a Hash.' unless attributes.is_a?(Hash)

      attributes = attributes.each_with_object({}) do |(k, v), h|
        unless self.class.acceptable_attribute_map.key?(k.to_sym)
          fail ArgumentError, "`#{k}` isn't a member of EnvelopeCreatedDocumentsInner."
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
    end

    # Refuses nil.
    def id=(id)
      fail ArgumentError, 'EnvelopeCreatedDocumentsInner needs id.' if id.nil?

      @id = id
    end

    # Refuses nil.
    def name=(name)
      fail ArgumentError, 'EnvelopeCreatedDocumentsInner needs name.' if name.nil?

      @name = name
    end

    # Refuses nil.
    def content_type=(content_type)
      fail ArgumentError, 'EnvelopeCreatedDocumentsInner needs content_type.' if content_type.nil?

      @content_type = content_type
    end

    # Refuses nil.
    def size_bytes=(size_bytes)
      fail ArgumentError, 'EnvelopeCreatedDocumentsInner needs size_bytes.' if size_bytes.nil?

      @size_bytes = size_bytes
    end

    # Refuses nil.
    def sha256=(sha256)
      fail ArgumentError, 'EnvelopeCreatedDocumentsInner needs sha256.' if sha256.nil?

      @sha256 = sha256
    end

    # Checks equality by comparing each attribute.
    def ==(o)
      return true if self.equal?(o)
      self.class == o.class &&
          id == o.id &&
          name == o.name &&
          content_type == o.content_type &&
          size_bytes == o.size_bytes &&
          sha256 == o.sha256
    end

    def eql?(o)
      self == o
    end

    # Calculates hash code according to all attributes.
    def hash
      [id, name, content_type, size_bytes, sha256].hash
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
