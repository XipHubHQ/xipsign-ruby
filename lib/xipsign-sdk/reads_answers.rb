# frozen_string_literal: true

# How every ApiClient reads an answer, and what a failed call raises: the status, and the API's own
# refusal with its headers, and nothing else of any answer.

require 'json'

module XipSignSdk
  # What a call raises where it fails: the generator's, with the API's refusal read from its body.
  class ApiError
    # The API's refusal this error carries, whose error's code is the one to branch on; nil where it
    # carries none, as where no answer came.
    #
    # @return [XipSignSdk::ErrorBody, nil]
    def refusal
      ApiError.refusal_in(response_body)
    end

    # The API's refusal a body reads as, or nil: an error whose code, message and request_id are each
    # text, which the model would otherwise make of any value.
    #
    # @api private
    def self.refusal_in(body)
      answer = JSON.parse(body.to_s.dup.force_encoding(Encoding::UTF_8))
      error = answer.is_a?(Hash) && answer['error']
      return nil unless error.is_a?(Hash) && error.values_at('code', 'message', 'request_id').all?(String)

      ErrorBody.build_from_hash(answer)
    rescue StandardError
      nil
    end
  end

  # What the SDK does in the generated ApiClient's place, whose reading would give back nil, with no
  # error, for an empty answer, null and some others that are none.
  module ReadsAnswers
    # A call with nothing to answer, as delete_webhook is, goes through with a 204 alone: any other
    # success, as a gateway's page at 200 is, is an answer that can't be read.
    def call_api(http_method, path, opts = {})
      data, status, headers = super
      if opts[:return_type].nil? && status != 204
        raise ApiError.new(code: status, message: "The answer couldn't be read."), cause: nil
      end

      [data, status, headers]
    end

    # Every answer is one JSON object. The generator's reading would take the first of several.
    def deserialize(response, return_type)
      raise TypeError unless JSON.parse(response.body.to_s.dup.force_encoding(Encoding::UTF_8)).is_a?(Hash)

      super
    rescue StandardError
      # The errors of Ruby's JSON and Time quote what they read, and would go on as this one's cause.
      raise ApiError.new(code: response.status, message: "The answer couldn't be read."), cause: nil
    end

    private

    # An answer that isn't a success is raised.
    def answered_otherwise(response)
      body = response.body.to_s
      refused = ApiError.refusal_in(body)
      raise ApiError.new(code: response.status, response_headers: (response.headers if refused),
                         response_body: (body if refused))
    end
  end

  ApiClient.prepend(ReadsAnswers)
  private_constant :ReadsAnswers
end
