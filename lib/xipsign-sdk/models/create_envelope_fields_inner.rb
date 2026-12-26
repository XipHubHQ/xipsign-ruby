=begin
XipSign API

API version: 2026-09-26

=end

require 'date'
require 'time'

module XipSignSdk
  class CreateEnvelopeFieldsInner < ApiModelBase
    attr_accessor :kind

    attr_accessor :recipient

    attr_accessor :document

    attr_accessor :page

    attr_accessor :x

    attr_accessor :y

    attr_accessor :width

    attr_accessor :height

    attr_accessor :shown_when

    attr_accessor :value

    attr_accessor :label

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'kind' => :'kind',
        :'recipient' => :'recipient',
        :'document' => :'document',
        :'page' => :'page',
        :'x' => :'x',
        :'y' => :'y',
        :'width' => :'width',
        :'height' => :'height',
        :'shown_when' => :'shown_when',
        :'value' => :'value',
        :'label' => :'label'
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
        :'recipient' => :'Integer',
        :'document' => :'Integer',
        :'page' => :'Integer',
        :'x' => :'Integer',
        :'y' => :'Integer',
        :'width' => :'Integer',
        :'height' => :'Integer',
        :'shown_when' => :'CreateEnvelopeFieldsInnerShownWhen',
        :'value' => :'Object',
        :'label' => :'String'
      }
    end

    # List of attributes with nullable: true
    def self.openapi_nullable
      Set.new([
        :'value',
      ])
    end

    # @param [Hash] attributes
    def initialize(attributes = {})
      fail ArgumentError, 'CreateEnvelopeFieldsInner takes a Hash.' unless attributes.is_a?(Hash)

      attributes = attributes.each_with_object({}) do |(k, v), h|
        unless self.class.acceptable_attribute_map.key?(k.to_sym)
          fail ArgumentError, "`#{k}` isn't a member of CreateEnvelopeFieldsInner."
        end

        h[k.to_sym] = v
      end

      if attributes.key?(:'kind')
        self.kind = attributes[:'kind']
      else
        self.kind = nil
      end

      if attributes.key?(:'recipient')
        self.recipient = attributes[:'recipient']
      else
        self.recipient = nil
      end

      if attributes.key?(:'document')
        self.document = attributes[:'document']
      else
        self.document = nil
      end

      if attributes.key?(:'page')
        self.page = attributes[:'page']
      else
        self.page = nil
      end

      if attributes.key?(:'x')
        self.x = attributes[:'x']
      else
        self.x = nil
      end

      if attributes.key?(:'y')
        self.y = attributes[:'y']
      else
        self.y = nil
      end

      if attributes.key?(:'width')
        self.width = attributes[:'width']
      else
        self.width = nil
      end

      if attributes.key?(:'height')
        self.height = attributes[:'height']
      else
        self.height = nil
      end

      if attributes.key?(:'shown_when')
        self.shown_when = attributes[:'shown_when']
      end

      if attributes.key?(:'value')
        self.value = attributes[:'value']
      end

      if attributes.key?(:'label')
        self.label = attributes[:'label']
      end
    end

    # Refuses nil.
    def kind=(kind)
      fail ArgumentError, 'CreateEnvelopeFieldsInner needs kind.' if kind.nil?

      @kind = kind
    end

    # Refuses nil.
    def recipient=(recipient)
      fail ArgumentError, 'CreateEnvelopeFieldsInner needs recipient.' if recipient.nil?

      @recipient = recipient
    end

    # Refuses nil.
    def document=(document)
      fail ArgumentError, 'CreateEnvelopeFieldsInner needs document.' if document.nil?

      @document = document
    end

    # Refuses nil.
    def page=(page)
      fail ArgumentError, 'CreateEnvelopeFieldsInner needs page.' if page.nil?

      @page = page
    end

    # Refuses nil.
    def x=(x)
      fail ArgumentError, 'CreateEnvelopeFieldsInner needs x.' if x.nil?

      @x = x
    end

    # Refuses nil.
    def y=(y)
      fail ArgumentError, 'CreateEnvelopeFieldsInner needs y.' if y.nil?

      @y = y
    end

    # Refuses nil.
    def width=(width)
      fail ArgumentError, 'CreateEnvelopeFieldsInner needs width.' if width.nil?

      @width = width
    end

    # Refuses nil.
    def height=(height)
      fail ArgumentError, 'CreateEnvelopeFieldsInner needs height.' if height.nil?

      @height = height
    end

    # Checks equality by comparing each attribute.
    def ==(o)
      return true if self.equal?(o)
      self.class == o.class &&
          kind == o.kind &&
          recipient == o.recipient &&
          document == o.document &&
          page == o.page &&
          x == o.x &&
          y == o.y &&
          width == o.width &&
          height == o.height &&
          shown_when == o.shown_when &&
          value == o.value &&
          label == o.label
    end

    def eql?(o)
      self == o
    end

    # Calculates hash code according to all attributes.
    def hash
      [kind, recipient, document, page, x, y, width, height, shown_when, value, label].hash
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
