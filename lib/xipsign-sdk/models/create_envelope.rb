=begin
XipSign API

API version: 2026-09-26

=end

require 'date'
require 'time'

module XipSignSdk
  class CreateEnvelope < ApiModelBase
    attr_accessor :title

    attr_accessor :documents

    attr_accessor :recipients

    attr_accessor :routing

    attr_accessor :fields

    attr_accessor :expires_at

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'title' => :'title',
        :'documents' => :'documents',
        :'recipients' => :'recipients',
        :'routing' => :'routing',
        :'fields' => :'fields',
        :'expires_at' => :'expires_at'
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
        :'title' => :'String',
        :'documents' => :'Array<CreateEnvelopeDocumentsInner>',
        :'recipients' => :'Array<CreateEnvelopeRecipientsInner>',
        :'routing' => :'String',
        :'fields' => :'Array<CreateEnvelopeFieldsInner>',
        :'expires_at' => :'Time'
      }
    end

    # List of attributes with nullable: true
    def self.openapi_nullable
      Set.new([
      ])
    end

    # @param [Hash] attributes
    def initialize(attributes = {})
      fail ArgumentError, 'CreateEnvelope takes a Hash.' unless attributes.is_a?(Hash)

      attributes = attributes.each_with_object({}) do |(k, v), h|
        unless self.class.acceptable_attribute_map.key?(k.to_sym)
          fail ArgumentError, "`#{k}` isn't a member of CreateEnvelope."
        end

        h[k.to_sym] = v
      end

      if attributes.key?(:'title')
        self.title = attributes[:'title']
      else
        self.title = nil
      end

      if attributes.key?(:'documents')
        self.documents = attributes[:'documents']
      else
        self.documents = nil
      end

      if attributes.key?(:'recipients')
        self.recipients = attributes[:'recipients']
      else
        self.recipients = nil
      end

      if attributes.key?(:'routing')
        self.routing = attributes[:'routing']
      else
        self.routing = 'in_order'
      end

      if attributes.key?(:'fields')
        self.fields = attributes[:'fields']
      end

      if attributes.key?(:'expires_at')
        self.expires_at = attributes[:'expires_at']
      else
        self.expires_at = nil
      end
    end

    # Refuses nil.
    def title=(title)
      fail ArgumentError, 'CreateEnvelope needs title.' if title.nil?

      @title = title
    end

    # Refuses nil.
    def documents=(documents)
      fail ArgumentError, 'CreateEnvelope needs documents.' if documents.nil?

      @documents = documents
    end

    # Refuses nil.
    def recipients=(recipients)
      fail ArgumentError, 'CreateEnvelope needs recipients.' if recipients.nil?

      @recipients = recipients
    end

    # Refuses nil.
    def expires_at=(expires_at)
      fail ArgumentError, 'CreateEnvelope needs expires_at.' if expires_at.nil?

      @expires_at = expires_at
    end

    # Checks equality by comparing each attribute.
    def ==(o)
      return true if self.equal?(o)
      self.class == o.class &&
          title == o.title &&
          documents == o.documents &&
          recipients == o.recipients &&
          routing == o.routing &&
          fields == o.fields &&
          expires_at == o.expires_at
    end

    def eql?(o)
      self == o
    end

    # Calculates hash code according to all attributes.
    def hash
      [title, documents, recipients, routing, fields, expires_at].hash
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
