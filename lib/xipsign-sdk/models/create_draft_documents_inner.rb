=begin
XipSign API

API version: 2026-09-26

=end

require 'date'
require 'time'

module XipSignSdk
  class CreateDraftDocumentsInner < ApiModelBase
    attr_accessor :name

    attr_accessor :url

    attr_accessor :sha256

    attr_accessor :origin

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'name' => :'name',
        :'url' => :'url',
        :'sha256' => :'sha256',
        :'origin' => :'origin'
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
        :'name' => :'String',
        :'url' => :'String',
        :'sha256' => :'String',
        :'origin' => :'String'
      }
    end

    # List of attributes with nullable: true
    def self.openapi_nullable
      Set.new([
      ])
    end

    # @param [Hash] attributes
    def initialize(attributes = {})
      fail ArgumentError, 'CreateDraftDocumentsInner takes a Hash.' unless attributes.is_a?(Hash)

      attributes = attributes.each_with_object({}) do |(k, v), h|
        unless self.class.acceptable_attribute_map.key?(k.to_sym)
          fail ArgumentError, "`#{k}` isn't a member of CreateDraftDocumentsInner."
        end

        h[k.to_sym] = v
      end

      if attributes.key?(:'name')
        self.name = attributes[:'name']
      else
        self.name = nil
      end

      if attributes.key?(:'url')
        self.url = attributes[:'url']
      else
        self.url = nil
      end

      if attributes.key?(:'sha256')
        self.sha256 = attributes[:'sha256']
      else
        self.sha256 = nil
      end

      if attributes.key?(:'origin')
        self.origin = attributes[:'origin']
      else
        self.origin = nil
      end
    end

    # Refuses nil.
    def name=(name)
      fail ArgumentError, 'CreateDraftDocumentsInner needs name.' if name.nil?

      @name = name
    end

    # Refuses nil.
    def url=(url)
      fail ArgumentError, 'CreateDraftDocumentsInner needs url.' if url.nil?

      @url = url
    end

    # Refuses nil.
    def sha256=(sha256)
      fail ArgumentError, 'CreateDraftDocumentsInner needs sha256.' if sha256.nil?

      @sha256 = sha256
    end

    # Refuses nil.
    def origin=(origin)
      fail ArgumentError, 'CreateDraftDocumentsInner needs origin.' if origin.nil?

      @origin = origin
    end

    # Checks equality by comparing each attribute.
    def ==(o)
      return true if self.equal?(o)
      self.class == o.class &&
          name == o.name &&
          url == o.url &&
          sha256 == o.sha256 &&
          origin == o.origin
    end

    def eql?(o)
      self == o
    end

    # Calculates hash code according to all attributes.
    def hash
      [name, url, sha256, origin].hash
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
