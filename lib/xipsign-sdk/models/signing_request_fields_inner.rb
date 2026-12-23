=begin
XipSign API

API version: 2026-09-26

=end

require 'date'
require 'time'

module XipSignSdk
  class SigningRequestFieldsInner < ApiModelBase
    attr_accessor :id

    attr_accessor :kind

    attr_accessor :document_id

    attr_accessor :page

    attr_accessor :x

    attr_accessor :y

    attr_accessor :width

    attr_accessor :height

    attr_accessor :text

    attr_accessor :checked

    attr_accessor :shown_when

    attr_accessor :label

    attr_accessor :attached

    attr_accessor :max_bytes

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'id' => :'id',
        :'kind' => :'kind',
        :'document_id' => :'document_id',
        :'page' => :'page',
        :'x' => :'x',
        :'y' => :'y',
        :'width' => :'width',
        :'height' => :'height',
        :'text' => :'text',
        :'checked' => :'checked',
        :'shown_when' => :'shown_when',
        :'label' => :'label',
        :'attached' => :'attached',
        :'max_bytes' => :'max_bytes'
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
        :'kind' => :'String',
        :'document_id' => :'String',
        :'page' => :'Integer',
        :'x' => :'Integer',
        :'y' => :'Integer',
        :'width' => :'Integer',
        :'height' => :'Integer',
        :'text' => :'String',
        :'checked' => :'Boolean',
        :'shown_when' => :'SigningRequestFieldsInnerShownWhen',
        :'label' => :'String',
        :'attached' => :'SigningRequestFieldsInnerAttached',
        :'max_bytes' => :'Integer'
      }
    end

    # List of attributes with nullable: true
    def self.openapi_nullable
      Set.new([
        :'text',
        :'checked',
        :'shown_when',
        :'label',
        :'attached',
        :'max_bytes'
      ])
    end

    # @param [Hash] attributes
    def initialize(attributes = {})
      fail ArgumentError, 'SigningRequestFieldsInner takes a Hash.' unless attributes.is_a?(Hash)

      attributes = attributes.each_with_object({}) do |(k, v), h|
        unless self.class.acceptable_attribute_map.key?(k.to_sym)
          fail ArgumentError, "`#{k}` isn't a member of SigningRequestFieldsInner."
        end

        h[k.to_sym] = v
      end

      if attributes.key?(:'id')
        self.id = attributes[:'id']
      else
        self.id = nil
      end

      if attributes.key?(:'kind')
        self.kind = attributes[:'kind']
      else
        self.kind = nil
      end

      if attributes.key?(:'document_id')
        self.document_id = attributes[:'document_id']
      else
        self.document_id = nil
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

      if attributes.key?(:'text')
        self.text = attributes[:'text']
      else
        fail ArgumentError, 'SigningRequestFieldsInner needs text.'
      end

      if attributes.key?(:'checked')
        self.checked = attributes[:'checked']
      else
        fail ArgumentError, 'SigningRequestFieldsInner needs checked.'
      end

      if attributes.key?(:'shown_when')
        self.shown_when = attributes[:'shown_when']
      else
        fail ArgumentError, 'SigningRequestFieldsInner needs shown_when.'
      end

      if attributes.key?(:'label')
        self.label = attributes[:'label']
      else
        fail ArgumentError, 'SigningRequestFieldsInner needs label.'
      end

      if attributes.key?(:'attached')
        self.attached = attributes[:'attached']
      else
        fail ArgumentError, 'SigningRequestFieldsInner needs attached.'
      end

      if attributes.key?(:'max_bytes')
        self.max_bytes = attributes[:'max_bytes']
      else
        fail ArgumentError, 'SigningRequestFieldsInner needs max_bytes.'
      end
    end

    # Refuses nil.
    def id=(id)
      fail ArgumentError, 'SigningRequestFieldsInner needs id.' if id.nil?

      @id = id
    end

    # Refuses nil.
    def kind=(kind)
      fail ArgumentError, 'SigningRequestFieldsInner needs kind.' if kind.nil?

      @kind = kind
    end

    # Refuses nil.
    def document_id=(document_id)
      fail ArgumentError, 'SigningRequestFieldsInner needs document_id.' if document_id.nil?

      @document_id = document_id
    end

    # Refuses nil.
    def page=(page)
      fail ArgumentError, 'SigningRequestFieldsInner needs page.' if page.nil?

      @page = page
    end

    # Refuses nil.
    def x=(x)
      fail ArgumentError, 'SigningRequestFieldsInner needs x.' if x.nil?

      @x = x
    end

    # Refuses nil.
    def y=(y)
      fail ArgumentError, 'SigningRequestFieldsInner needs y.' if y.nil?

      @y = y
    end

    # Refuses nil.
    def width=(width)
      fail ArgumentError, 'SigningRequestFieldsInner needs width.' if width.nil?

      @width = width
    end

    # Refuses nil.
    def height=(height)
      fail ArgumentError, 'SigningRequestFieldsInner needs height.' if height.nil?

      @height = height
    end

    # Checks equality by comparing each attribute.
    def ==(o)
      return true if self.equal?(o)
      self.class == o.class &&
          id == o.id &&
          kind == o.kind &&
          document_id == o.document_id &&
          page == o.page &&
          x == o.x &&
          y == o.y &&
          width == o.width &&
          height == o.height &&
          text == o.text &&
          checked == o.checked &&
          shown_when == o.shown_when &&
          label == o.label &&
          attached == o.attached &&
          max_bytes == o.max_bytes
    end

    def eql?(o)
      self == o
    end

    # Calculates hash code according to all attributes.
    def hash
      [id, kind, document_id, page, x, y, width, height, text, checked, shown_when, label, attached, max_bytes].hash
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
