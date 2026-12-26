=begin
XipSign API

API version: 2026-09-26

=end

require 'date'
require 'time'

module XipSignSdk
  class WebhookCreated < ApiModelBase
    attr_accessor :id

    attr_accessor :url

    attr_accessor :events

    attr_accessor :created_at

    attr_accessor :secret

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'id' => :'id',
        :'url' => :'url',
        :'events' => :'events',
        :'created_at' => :'created_at',
        :'secret' => :'secret'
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
        :'url' => :'String',
        :'events' => :'Array<String>',
        :'created_at' => :'Time',
        :'secret' => :'String'
      }
    end

    # List of attributes with nullable: true
    def self.openapi_nullable
      Set.new([
        :'secret'
      ])
    end

    # @param [Hash] attributes
    def initialize(attributes = {})
      fail ArgumentError, 'WebhookCreated takes a Hash.' unless attributes.is_a?(Hash)

      attributes = attributes.each_with_object({}) do |(k, v), h|
        unless self.class.acceptable_attribute_map.key?(k.to_sym)
          fail ArgumentError, "`#{k}` isn't a member of WebhookCreated."
        end

        h[k.to_sym] = v
      end

      if attributes.key?(:'id')
        self.id = attributes[:'id']
      else
        self.id = nil
      end

      if attributes.key?(:'url')
        self.url = attributes[:'url']
      else
        self.url = nil
      end

      if attributes.key?(:'events')
        self.events = attributes[:'events']
      else
        self.events = nil
      end

      if attributes.key?(:'created_at')
        self.created_at = attributes[:'created_at']
      else
        self.created_at = nil
      end

      if attributes.key?(:'secret')
        self.secret = attributes[:'secret']
      else
        fail ArgumentError, 'WebhookCreated needs secret.'
      end
    end

    # Refuses nil.
    def id=(id)
      fail ArgumentError, 'WebhookCreated needs id.' if id.nil?

      @id = id
    end

    # Refuses nil.
    def url=(url)
      fail ArgumentError, 'WebhookCreated needs url.' if url.nil?

      @url = url
    end

    # Refuses nil.
    def events=(events)
      fail ArgumentError, 'WebhookCreated needs events.' if events.nil?

      @events = events
    end

    # Refuses nil.
    def created_at=(created_at)
      fail ArgumentError, 'WebhookCreated needs created_at.' if created_at.nil?

      @created_at = created_at
    end

    # Checks equality by comparing each attribute.
    def ==(o)
      return true if self.equal?(o)
      self.class == o.class &&
          id == o.id &&
          url == o.url &&
          events == o.events &&
          created_at == o.created_at &&
          secret == o.secret
    end

    def eql?(o)
      self == o
    end

    # Calculates hash code according to all attributes.
    def hash
      [id, url, events, created_at, secret].hash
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
