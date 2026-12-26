=begin
XipSign API

API version: 2026-09-26

=end

require 'date'
require 'time'

module XipSignSdk
  class SigningRequestFilledInnerValue < ApiModelBase
    attr_accessor :kind

    attr_accessor :text

    attr_accessor :day

    attr_accessor :checked

    attr_accessor :name

    attr_accessor :mark_sha256

    attr_accessor :signer

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'kind' => :'kind',
        :'text' => :'text',
        :'day' => :'day',
        :'checked' => :'checked',
        :'name' => :'name',
        :'mark_sha256' => :'mark_sha256',
        :'signer' => :'signer'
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
        :'kind' => :'String',
        :'text' => :'String',
        :'day' => :'Date',
        :'checked' => :'Boolean',
        :'name' => :'String',
        :'mark_sha256' => :'String',
        :'signer' => :'SigningRequestFilledInnerValueSigner'
      }
    end

    # List of attributes with nullable: true
    def self.openapi_nullable
      Set.new([
      ])
    end

    # The members each kind of the value has besides its kind, by the API's names: a known kind is
    # held to its own.
    def self.kinds
      { 'text' => ['text'], 'day' => ['day'], 'checkbox' => ['checked'], 'file' => ['name'], 'mark' => ['mark_sha256', 'signer'] }
    end

    # @param [Hash] attributes
    def initialize(attributes = {})
      fail ArgumentError, 'SigningRequestFilledInnerValue takes a Hash.' unless attributes.is_a?(Hash)

      attributes = attributes.each_with_object({}) do |(k, v), h|
        unless self.class.acceptable_attribute_map.key?(k.to_sym)
          fail ArgumentError, "`#{k}` isn't a member of SigningRequestFilledInnerValue."
        end

        h[k.to_sym] = v
      end

      if attributes.key?(:'kind')
        self.kind = attributes[:'kind']
      else
        self.kind = nil
      end

      if attributes.key?(:'text')
        self.text = attributes[:'text']
      end

      if attributes.key?(:'day')
        self.day = attributes[:'day']
      end

      if attributes.key?(:'checked')
        self.checked = attributes[:'checked']
      end

      if attributes.key?(:'name')
        self.name = attributes[:'name']
      end

      if attributes.key?(:'mark_sha256')
        self.mark_sha256 = attributes[:'mark_sha256']
      end

      if attributes.key?(:'signer')
        self.signer = attributes[:'signer']
      end
    end

    # Refuses nil.
    def kind=(kind)
      fail ArgumentError, 'SigningRequestFilledInnerValue needs kind.' if kind.nil?

      @kind = kind
    end

    # Checks equality by comparing each attribute.
    def ==(o)
      return true if self.equal?(o)
      self.class == o.class &&
          kind == o.kind &&
          text == o.text &&
          day == o.day &&
          checked == o.checked &&
          name == o.name &&
          mark_sha256 == o.mark_sha256 &&
          signer == o.signer
    end

    def eql?(o)
      self == o
    end

    # Calculates hash code according to all attributes.
    def hash
      [kind, text, day, checked, name, mark_sha256, signer].hash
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
