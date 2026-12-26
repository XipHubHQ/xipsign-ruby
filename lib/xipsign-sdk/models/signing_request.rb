=begin
XipSign API

API version: 2026-09-26

=end

require 'date'
require 'time'

module XipSignSdk
  class SigningRequest < ApiModelBase
    attr_accessor :envelope

    attr_accessor :sender

    attr_accessor :recipient

    attr_accessor :fields

    attr_accessor :documents

    attr_accessor :filled

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'envelope' => :'envelope',
        :'sender' => :'sender',
        :'recipient' => :'recipient',
        :'fields' => :'fields',
        :'documents' => :'documents',
        :'filled' => :'filled'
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
        :'envelope' => :'SigningRequestEnvelope',
        :'sender' => :'SigningRequestSender',
        :'recipient' => :'SigningRequestRecipient',
        :'fields' => :'Array<SigningRequestFieldsInner>',
        :'documents' => :'Array<SigningRequestDocumentsInner>',
        :'filled' => :'Array<SigningRequestFilledInner>'
      }
    end

    # List of attributes with nullable: true
    def self.openapi_nullable
      Set.new([
      ])
    end

    # @param [Hash] attributes
    def initialize(attributes = {})
      fail ArgumentError, 'SigningRequest takes a Hash.' unless attributes.is_a?(Hash)

      attributes = attributes.each_with_object({}) do |(k, v), h|
        unless self.class.acceptable_attribute_map.key?(k.to_sym)
          fail ArgumentError, "`#{k}` isn't a member of SigningRequest."
        end

        h[k.to_sym] = v
      end

      if attributes.key?(:'envelope')
        self.envelope = attributes[:'envelope']
      else
        self.envelope = nil
      end

      if attributes.key?(:'sender')
        self.sender = attributes[:'sender']
      else
        self.sender = nil
      end

      if attributes.key?(:'recipient')
        self.recipient = attributes[:'recipient']
      else
        self.recipient = nil
      end

      if attributes.key?(:'fields')
        self.fields = attributes[:'fields']
      else
        self.fields = nil
      end

      if attributes.key?(:'documents')
        self.documents = attributes[:'documents']
      else
        self.documents = nil
      end

      if attributes.key?(:'filled')
        self.filled = attributes[:'filled']
      else
        self.filled = nil
      end
    end

    # Refuses nil.
    def envelope=(envelope)
      fail ArgumentError, 'SigningRequest needs envelope.' if envelope.nil?

      @envelope = envelope
    end

    # Refuses nil.
    def sender=(sender)
      fail ArgumentError, 'SigningRequest needs sender.' if sender.nil?

      @sender = sender
    end

    # Refuses nil.
    def recipient=(recipient)
      fail ArgumentError, 'SigningRequest needs recipient.' if recipient.nil?

      @recipient = recipient
    end

    # Refuses nil.
    def fields=(fields)
      fail ArgumentError, 'SigningRequest needs fields.' if fields.nil?

      @fields = fields
    end

    # Refuses nil.
    def documents=(documents)
      fail ArgumentError, 'SigningRequest needs documents.' if documents.nil?

      @documents = documents
    end

    # Refuses nil.
    def filled=(filled)
      fail ArgumentError, 'SigningRequest needs filled.' if filled.nil?

      @filled = filled
    end

    # Checks equality by comparing each attribute.
    def ==(o)
      return true if self.equal?(o)
      self.class == o.class &&
          envelope == o.envelope &&
          sender == o.sender &&
          recipient == o.recipient &&
          fields == o.fields &&
          documents == o.documents &&
          filled == o.filled
    end

    def eql?(o)
      self == o
    end

    # Calculates hash code according to all attributes.
    def hash
      [envelope, sender, recipient, fields, documents, filled].hash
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
