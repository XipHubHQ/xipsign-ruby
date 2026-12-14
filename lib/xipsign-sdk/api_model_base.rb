=begin
XipSign API

API version: 2026-09-26

=end

module XipSignSdk
  class ApiModelBase
    # RFC 3339's date and date-time, the forms the API's document names.
    FULL_DATE = /\d{4}-\d\d-\d\d/
    DATE_TIME = /\A#{FULL_DATE}[Tt]([01]\d|2[0-3]):[0-5]\d:([0-5]\d|60)(\.\d+)?([Zz]|[+-]([01]\d|2[0-3]):[0-5]\d)\z/
    private_constant :FULL_DATE, :DATE_TIME

    # The value read as the type. A value of another JSON type is refused, never turned into one.
    def self._deserialize(type, value)
      case type.to_sym
      when :Time
        # Date refuses a day its month lacks, which Time would carry into the next.
        Date.iso8601(_written(DATE_TIME, value)[0, 10])
        Time.iso8601(value)
      when :Date
        Date.iso8601(_written(/\A#{FULL_DATE}\z/, value))
      when :String
        _held(String, value)
      when :Integer
        _held(Integer, value)
      when :Float
        _held(Numeric, value).to_f
      when :Boolean
        raise TypeError unless [true, false].include?(value)

        value
      when :Object
        # generic object (usually a Hash), return directly
        value
      when /\AArray<(?<inner_type>.+)>\z/
        inner_type = Regexp.last_match[:inner_type]
        _held(Array, value).map { |v| _deserialize(inner_type, v) }
      when /\AHash<.+?, (?<v_type>.+)>\z/
        v_type = Regexp.last_match[:v_type]
        _held(Hash, value).to_h { |k, v| [k.to_s, _deserialize(v_type, v)] }
      else # model
        XipSignSdk.const_get(type).build_from_hash(_held(Hash, value))
      end
    end

    # The value where it is of the kind, and a TypeError where it isn't.
    def self._held(kind, value)
      raise TypeError unless value.is_a?(kind)

      value
    end

    # The value where it is a String written in the form, and a TypeError where it isn't.
    def self._written(form, value)
      raise TypeError unless _held(String, value).match?(form)

      value
    end

    def to_s
      to_hash.to_s
    end

    # Returns the value as to_hash writes it: a list and a map item by item, a model as its hash,
    # and anything else as it is.
    # @param [Object] value Any valid value
    def _to_hash(value)
      if value.is_a?(Array)
        # A nil stays where it is, so that each item keeps its place, which a field's recipient and
        # document count by, and the API answers the nil.
        value.map { |v| _to_hash(v) }
      elsif value.is_a?(Hash)
        {}.tap do |hash|
          value.each { |k, v| hash[k] = _to_hash(v) }
        end
      elsif value.respond_to? :to_hash
        value.to_hash
      else
        value
      end
    end
  end
end
