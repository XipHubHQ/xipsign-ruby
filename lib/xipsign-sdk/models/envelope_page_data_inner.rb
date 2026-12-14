=begin
XipSign API

API version: 2026-09-26

=end

require 'date'
require 'time'

module XipSignSdk
  class EnvelopePageDataInner < ApiModelBase
    attr_accessor :id

    attr_accessor :title

    attr_accessor :status

    attr_accessor :recipients

    attr_accessor :waiting_on

    attr_accessor :declined_by

    attr_accessor :updated_at

    attr_accessor :state

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'id' => :'id',
        :'title' => :'title',
        :'status' => :'status',
        :'recipients' => :'recipients',
        :'waiting_on' => :'waiting_on',
        :'declined_by' => :'declined_by',
        :'updated_at' => :'updated_at',
        :'state' => :'state'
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
        :'title' => :'String',
        :'status' => :'String',
        :'recipients' => :'Array<String>',
        :'waiting_on' => :'Array<String>',
        :'declined_by' => :'String',
        :'updated_at' => :'Time',
        :'state' => :'String'
      }
    end

    # List of attributes with nullable: true
    def self.openapi_nullable
      Set.new([
        :'declined_by',
      ])
    end

    # @param [Hash] attributes
    def initialize(attributes = {})
      fail ArgumentError, 'EnvelopePageDataInner takes a Hash.' unless attributes.is_a?(Hash)

      attributes = attributes.each_with_object({}) do |(k, v), h|
        unless self.class.acceptable_attribute_map.key?(k.to_sym)
          fail ArgumentError, "`#{k}` isn't a member of EnvelopePageDataInner."
        end

        h[k.to_sym] = v
      end

      if attributes.key?(:'id')
        self.id = attributes[:'id']
      else
        self.id = nil
      end

      if attributes.key?(:'title')
        self.title = attributes[:'title']
      else
        self.title = nil
      end

      if attributes.key?(:'status')
        self.status = attributes[:'status']
      else
        self.status = nil
      end

      if attributes.key?(:'recipients')
        self.recipients = attributes[:'recipients']
      else
        self.recipients = nil
      end

      if attributes.key?(:'waiting_on')
        self.waiting_on = attributes[:'waiting_on']
      else
        self.waiting_on = nil
      end

      if attributes.key?(:'declined_by')
        self.declined_by = attributes[:'declined_by']
      else
        fail ArgumentError, 'EnvelopePageDataInner needs declined_by.'
      end

      if attributes.key?(:'updated_at')
        self.updated_at = attributes[:'updated_at']
      else
        self.updated_at = nil
      end

      if attributes.key?(:'state')
        self.state = attributes[:'state']
      else
        self.state = nil
      end
    end

    # Refuses nil.
    def id=(id)
      fail ArgumentError, 'EnvelopePageDataInner needs id.' if id.nil?

      @id = id
    end

    # Refuses nil.
    def title=(title)
      fail ArgumentError, 'EnvelopePageDataInner needs title.' if title.nil?

      @title = title
    end

    # Refuses nil.
    def status=(status)
      fail ArgumentError, 'EnvelopePageDataInner needs status.' if status.nil?

      @status = status
    end

    # Refuses nil.
    def recipients=(recipients)
      fail ArgumentError, 'EnvelopePageDataInner needs recipients.' if recipients.nil?

      @recipients = recipients
    end

    # Refuses nil.
    def waiting_on=(waiting_on)
      fail ArgumentError, 'EnvelopePageDataInner needs waiting_on.' if waiting_on.nil?

      @waiting_on = waiting_on
    end

    # Refuses nil.
    def updated_at=(updated_at)
      fail ArgumentError, 'EnvelopePageDataInner needs updated_at.' if updated_at.nil?

      @updated_at = updated_at
    end

    # Refuses nil.
    def state=(state)
      fail ArgumentError, 'EnvelopePageDataInner needs state.' if state.nil?

      @state = state
    end

    # Checks equality by comparing each attribute.
    def ==(o)
      return true if self.equal?(o)
      self.class == o.class &&
          id == o.id &&
          title == o.title &&
          status == o.status &&
          recipients == o.recipients &&
          waiting_on == o.waiting_on &&
          declined_by == o.declined_by &&
          updated_at == o.updated_at &&
          state == o.state
    end

    def eql?(o)
      self == o
    end

    # Calculates hash code according to all attributes.
    def hash
      [id, title, status, recipients, waiting_on, declined_by, updated_at, state].hash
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
