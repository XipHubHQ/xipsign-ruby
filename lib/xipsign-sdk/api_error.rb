=begin
XipSign API

API version: 2026-09-26

=end

module XipSignSdk
  class ApiError < StandardError
    # The status, and, where the answer is the API's refusal, its headers, Retry-After among them, and
    # its body.
    attr_reader :code, :response_headers, :response_body

    def initialize(arg = nil)
      if arg.is_a? Hash
        super(arg[:message])

        arg.each do |k, v|
          instance_variable_set "@#{k}", v
        end
      else
        super arg
        @message = arg
      end
    end

    def to_s
      message
    end

    # An answer is quoted in no message, since one from in front of the API is not the API's.
    def message
      [@message, ("HTTP status code: #{code}" if code)].compact.join("\n")
    end
  end
end
