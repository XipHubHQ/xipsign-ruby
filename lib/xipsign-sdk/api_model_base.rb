=begin
XipSign API

API version: 2026-09-26

=end

module XipSignSdk
  class ApiModelBase
    # The value read as the type.
    def self._deserialize(type, value)
      case type.to_sym
      when :Time
        Time.parse(value)
      when :Date
        Date.parse(value)
      when :String
        value.to_s
      when :Integer
        value.to_i
      when :Float
        value.to_f
      when :Boolean
        if value.to_s =~ /\A(true|t|yes|y|1)\z/i
          true
        else
          false
        end
      when :Object
        # generic object (usually a Hash), return directly
        value
      when /\AArray<(?<inner_type>.+)>\z/
        inner_type = Regexp.last_match[:inner_type]
        value.map { |v| _deserialize(inner_type, v) }
      when /\AHash<(?<k_type>.+?), (?<v_type>.+)>\z/
        k_type = Regexp.last_match[:k_type]
        v_type = Regexp.last_match[:v_type]
        {}.tap do |hash|
          value.each do |k, v|
            hash[_deserialize(k_type, k)] = _deserialize(v_type, v)
          end
        end
      else # model
        XipSignSdk.const_get(type).build_from_hash(value)
      end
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
