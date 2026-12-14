=begin
XipSign API

API version: 2026-09-26

=end

require 'date'
require 'time'

module XipSignSdk
  class Envelope < ApiModelBase
    attr_accessor :id

    attr_accessor :title

    attr_accessor :status

    attr_accessor :seal_failure

    attr_accessor :sealed_copy

    attr_accessor :routing

    attr_accessor :created_at

    attr_accessor :expires_at

    attr_accessor :documents

    attr_accessor :recipients

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'id' => :'id',
        :'title' => :'title',
        :'status' => :'status',
        :'seal_failure' => :'seal_failure',
        :'sealed_copy' => :'sealed_copy',
        :'routing' => :'routing',
        :'created_at' => :'created_at',
        :'expires_at' => :'expires_at',
        :'documents' => :'documents',
        :'recipients' => :'recipients'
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
        :'seal_failure' => :'EnvelopeSealFailure',
        :'sealed_copy' => :'EnvelopeSealedCopy',
        :'routing' => :'String',
        :'created_at' => :'Time',
        :'expires_at' => :'Time',
        :'documents' => :'Array<EnvelopeDocumentsInner>',
        :'recipients' => :'Array<EnvelopeRecipientsInner>'
      }
    end

    # List of attributes with nullable: true
    def self.openapi_nullable
      Set.new([
        :'seal_failure',
        :'sealed_copy',
      ])
    end

    # @param [Hash] attributes
    def initialize(attributes = {})
      fail ArgumentError, 'Envelope takes a Hash.' unless attributes.is_a?(Hash)

      attributes = attributes.each_with_object({}) do |(k, v), h|
        unless self.class.acceptable_attribute_map.key?(k.to_sym)
          fail ArgumentError, "`#{k}` isn't a member of Envelope."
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

      if attributes.key?(:'seal_failure')
        self.seal_failure = attributes[:'seal_failure']
      else
        fail ArgumentError, 'Envelope needs seal_failure.'
      end

      if attributes.key?(:'sealed_copy')
        self.sealed_copy = attributes[:'sealed_copy']
      else
        fail ArgumentError, 'Envelope needs sealed_copy.'
      end

      if attributes.key?(:'routing')
        self.routing = attributes[:'routing']
      else
        self.routing = nil
      end

      if attributes.key?(:'created_at')
        self.created_at = attributes[:'created_at']
      else
        self.created_at = nil
      end

      if attributes.key?(:'expires_at')
        self.expires_at = attributes[:'expires_at']
      else
        self.expires_at = nil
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
    end

    # Refuses nil.
    def id=(id)
      fail ArgumentError, 'Envelope needs id.' if id.nil?

      @id = id
    end

    # Refuses nil.
    def title=(title)
      fail ArgumentError, 'Envelope needs title.' if title.nil?

      @title = title
    end

    # Refuses nil.
    def status=(status)
      fail ArgumentError, 'Envelope needs status.' if status.nil?

      @status = status
    end

    # Refuses nil.
    def routing=(routing)
      fail ArgumentError, 'Envelope needs routing.' if routing.nil?

      @routing = routing
    end

    # Refuses nil.
    def created_at=(created_at)
      fail ArgumentError, 'Envelope needs created_at.' if created_at.nil?

      @created_at = created_at
    end

    # Refuses nil.
    def expires_at=(expires_at)
      fail ArgumentError, 'Envelope needs expires_at.' if expires_at.nil?

      @expires_at = expires_at
    end

    # Refuses nil.
    def documents=(documents)
      fail ArgumentError, 'Envelope needs documents.' if documents.nil?

      @documents = documents
    end

    # Refuses nil.
    def recipients=(recipients)
      fail ArgumentError, 'Envelope needs recipients.' if recipients.nil?

      @recipients = recipients
    end

    # Checks equality by comparing each attribute.
    def ==(o)
      return true if self.equal?(o)
      self.class == o.class &&
          id == o.id &&
          title == o.title &&
          status == o.status &&
          seal_failure == o.seal_failure &&
          sealed_copy == o.sealed_copy &&
          routing == o.routing &&
          created_at == o.created_at &&
          expires_at == o.expires_at &&
          documents == o.documents &&
          recipients == o.recipients
    end

    def eql?(o)
      self == o
    end

    # Calculates hash code according to all attributes.
    def hash
      [id, title, status, seal_failure, sealed_copy, routing, created_at, expires_at, documents, recipients].hash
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
