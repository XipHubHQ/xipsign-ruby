=begin
XipSign API

API version: 2026-09-26

=end

require 'date'
require 'time'

module XipSignSdk
  class EnvelopePage < ApiModelBase
    attr_accessor :data

    attr_accessor :has_more

    attr_accessor :next_cursor

    attr_accessor :previous_cursor

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'data' => :'data',
        :'has_more' => :'has_more',
        :'next_cursor' => :'next_cursor',
        :'previous_cursor' => :'previous_cursor'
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
        :'data' => :'Array<EnvelopePageDataInner>',
        :'has_more' => :'Boolean',
        :'next_cursor' => :'String',
        :'previous_cursor' => :'String'
      }
    end

    # List of attributes with nullable: true
    def self.openapi_nullable
      Set.new([
        :'next_cursor',
        :'previous_cursor'
      ])
    end

    # @param [Hash] attributes
    def initialize(attributes = {})
      fail ArgumentError, 'EnvelopePage takes a Hash.' unless attributes.is_a?(Hash)

      attributes = attributes.each_with_object({}) do |(k, v), h|
        unless self.class.acceptable_attribute_map.key?(k.to_sym)
          fail ArgumentError, "`#{k}` isn't a member of EnvelopePage."
        end

        h[k.to_sym] = v
      end

      if attributes.key?(:'data')
        self.data = attributes[:'data']
      else
        self.data = nil
      end

      if attributes.key?(:'has_more')
        self.has_more = attributes[:'has_more']
      else
        self.has_more = nil
      end

      if attributes.key?(:'next_cursor')
        self.next_cursor = attributes[:'next_cursor']
      else
        fail ArgumentError, 'EnvelopePage needs next_cursor.'
      end

      if attributes.key?(:'previous_cursor')
        self.previous_cursor = attributes[:'previous_cursor']
      else
        fail ArgumentError, 'EnvelopePage needs previous_cursor.'
      end
    end

    # Refuses nil.
    def data=(data)
      fail ArgumentError, 'EnvelopePage needs data.' if data.nil?

      @data = data
    end

    # Refuses nil.
    def has_more=(has_more)
      fail ArgumentError, 'EnvelopePage needs has_more.' if has_more.nil?

      @has_more = has_more
    end

    # Checks equality by comparing each attribute.
    def ==(o)
      return true if self.equal?(o)
      self.class == o.class &&
          data == o.data &&
          has_more == o.has_more &&
          next_cursor == o.next_cursor &&
          previous_cursor == o.previous_cursor
    end

    def eql?(o)
      self == o
    end

    # Calculates hash code according to all attributes.
    def hash
      [data, has_more, next_cursor, previous_cursor].hash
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
