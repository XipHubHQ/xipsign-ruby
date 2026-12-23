=begin
XipSign API

API version: 2026-09-26

=end

require 'date'
require 'time'

module XipSignSdk
  class EnvelopeRecipientsInner < ApiModelBase
    attr_accessor :id

    attr_accessor :order

    attr_accessor :name

    attr_accessor :email

    attr_accessor :role

    attr_accessor :host_email

    attr_accessor :status

    attr_accessor :signed_at

    attr_accessor :approved_at

    attr_accessor :declined_at

    attr_accessor :decline_reason

    attr_accessor :handed_off_at

    attr_accessor :handed_off_to

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'id' => :'id',
        :'order' => :'order',
        :'name' => :'name',
        :'email' => :'email',
        :'role' => :'role',
        :'host_email' => :'host_email',
        :'status' => :'status',
        :'signed_at' => :'signed_at',
        :'approved_at' => :'approved_at',
        :'declined_at' => :'declined_at',
        :'decline_reason' => :'decline_reason',
        :'handed_off_at' => :'handed_off_at',
        :'handed_off_to' => :'handed_off_to'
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
        :'order' => :'Integer',
        :'name' => :'String',
        :'email' => :'String',
        :'role' => :'String',
        :'host_email' => :'String',
        :'status' => :'String',
        :'signed_at' => :'Time',
        :'approved_at' => :'Time',
        :'declined_at' => :'Time',
        :'decline_reason' => :'String',
        :'handed_off_at' => :'Time',
        :'handed_off_to' => :'String'
      }
    end

    # List of attributes with nullable: true
    def self.openapi_nullable
      Set.new([
        :'host_email',
        :'signed_at',
        :'approved_at',
        :'declined_at',
        :'decline_reason',
        :'handed_off_at',
        :'handed_off_to'
      ])
    end

    # @param [Hash] attributes
    def initialize(attributes = {})
      fail ArgumentError, 'EnvelopeRecipientsInner takes a Hash.' unless attributes.is_a?(Hash)

      attributes = attributes.each_with_object({}) do |(k, v), h|
        unless self.class.acceptable_attribute_map.key?(k.to_sym)
          fail ArgumentError, "`#{k}` isn't a member of EnvelopeRecipientsInner."
        end

        h[k.to_sym] = v
      end

      if attributes.key?(:'id')
        self.id = attributes[:'id']
      else
        self.id = nil
      end

      if attributes.key?(:'order')
        self.order = attributes[:'order']
      else
        self.order = nil
      end

      if attributes.key?(:'name')
        self.name = attributes[:'name']
      else
        self.name = nil
      end

      if attributes.key?(:'email')
        self.email = attributes[:'email']
      else
        self.email = nil
      end

      if attributes.key?(:'role')
        self.role = attributes[:'role']
      else
        self.role = nil
      end

      if attributes.key?(:'host_email')
        self.host_email = attributes[:'host_email']
      else
        fail ArgumentError, 'EnvelopeRecipientsInner needs host_email.'
      end

      if attributes.key?(:'status')
        self.status = attributes[:'status']
      else
        self.status = nil
      end

      if attributes.key?(:'signed_at')
        self.signed_at = attributes[:'signed_at']
      else
        fail ArgumentError, 'EnvelopeRecipientsInner needs signed_at.'
      end

      if attributes.key?(:'approved_at')
        self.approved_at = attributes[:'approved_at']
      else
        fail ArgumentError, 'EnvelopeRecipientsInner needs approved_at.'
      end

      if attributes.key?(:'declined_at')
        self.declined_at = attributes[:'declined_at']
      else
        fail ArgumentError, 'EnvelopeRecipientsInner needs declined_at.'
      end

      if attributes.key?(:'decline_reason')
        self.decline_reason = attributes[:'decline_reason']
      else
        fail ArgumentError, 'EnvelopeRecipientsInner needs decline_reason.'
      end

      if attributes.key?(:'handed_off_at')
        self.handed_off_at = attributes[:'handed_off_at']
      else
        fail ArgumentError, 'EnvelopeRecipientsInner needs handed_off_at.'
      end

      if attributes.key?(:'handed_off_to')
        self.handed_off_to = attributes[:'handed_off_to']
      else
        fail ArgumentError, 'EnvelopeRecipientsInner needs handed_off_to.'
      end
    end

    # Refuses nil.
    def id=(id)
      fail ArgumentError, 'EnvelopeRecipientsInner needs id.' if id.nil?

      @id = id
    end

    # Refuses nil.
    def order=(order)
      fail ArgumentError, 'EnvelopeRecipientsInner needs order.' if order.nil?

      @order = order
    end

    # Refuses nil.
    def name=(name)
      fail ArgumentError, 'EnvelopeRecipientsInner needs name.' if name.nil?

      @name = name
    end

    # Refuses nil.
    def email=(email)
      fail ArgumentError, 'EnvelopeRecipientsInner needs email.' if email.nil?

      @email = email
    end

    # Refuses nil.
    def role=(role)
      fail ArgumentError, 'EnvelopeRecipientsInner needs role.' if role.nil?

      @role = role
    end

    # Refuses nil.
    def status=(status)
      fail ArgumentError, 'EnvelopeRecipientsInner needs status.' if status.nil?

      @status = status
    end

    # Checks equality by comparing each attribute.
    def ==(o)
      return true if self.equal?(o)
      self.class == o.class &&
          id == o.id &&
          order == o.order &&
          name == o.name &&
          email == o.email &&
          role == o.role &&
          host_email == o.host_email &&
          status == o.status &&
          signed_at == o.signed_at &&
          approved_at == o.approved_at &&
          declined_at == o.declined_at &&
          decline_reason == o.decline_reason &&
          handed_off_at == o.handed_off_at &&
          handed_off_to == o.handed_off_to
    end

    def eql?(o)
      self == o
    end

    # Calculates hash code according to all attributes.
    def hash
      [id, order, name, email, role, host_email, status, signed_at, approved_at, declined_at, decline_reason, handed_off_at, handed_off_to].hash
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
