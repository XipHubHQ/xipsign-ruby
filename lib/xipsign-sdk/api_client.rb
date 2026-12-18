=begin
XipSign API

API version: 2026-09-26

=end

require 'date'
require 'json'
require 'time'
require 'faraday'

module XipSignSdk
  class ApiClient
    # The Configuration object holding settings to be used in the API client.
    attr_accessor :config

    # Defines the headers to be used in HTTP requests of all API calls by default.
    #
    # @return [Hash]
    attr_accessor :default_headers

    # @param config [Configuration] the client's settings
    def initialize(config = Configuration.default)
      @config = config
      @user_agent = "xipsign-ruby/0.1.0"
      @default_headers = {
        'Content-Type' => 'application/json',
        'User-Agent' => @user_agent
      }
    end

    def self.default
      @@default ||= ApiClient.new
    end

    # Call an API with given options.
    #
    # @return [Array<(Object, Integer, Hash)>] an array of 3 elements:
    #   the data deserialized from response body (could be nil), response status code and response headers.
    def call_api(http_method, path, opts = {})
      begin
        response = connection.public_send(http_method.to_sym.downcase) do |req|
          build_request(path, req, opts)
        end

        return answered_otherwise(response) unless response.success?
      rescue Faraday::TimeoutError
        fail ApiError.new('Connection timed out'), cause: nil
      rescue Faraday::ConnectionFailed, Faraday::SSLError
        fail ApiError.new('Connection failed'), cause: nil
      end

      data = deserialize(response, opts[:return_type]) if opts[:return_type]
      return data, response.status, response.headers
    end

    # Builds the HTTP request
    #
    # @param [String] path URL path
    # @option opts [Hash] :header_params Header parameters
    # @option opts [Hash] :query_params Query parameters
    # @option opts [String] :body HTTP body
    # @return [Faraday::Request] A Faraday Request
    def build_request(path, request, opts = {})
      request.headers = @default_headers.merge(opts[:header_params] || {})
      request.body = opts[:body]

      # Overload default options only if provided
      request.options.params_encoder = config.params_encoder if config.params_encoder
      request.options.timeout        = config.timeout        if config.timeout

      request.url build_request_url(path)
      request.params = opts[:query_params] || {}
      request
    end

    def connection
      @connection ||= build_connection
    end

    def build_connection
      Faraday.new(url: config.base_url, ssl: ssl_options, proxy: config.proxy) do |conn|
        config.configure_middleware(conn)
        if config.scheme == 'http'
          # The key goes in the clear, so it goes by Ruby's own client, and through your proxy or
          # none: an adapter on libcurl would take one from the environment, for this machine too.
          conn.adapter(:net_http)
          conn.proxy = config.proxy
        else
          conn.adapter(Faraday.default_adapter)
        end
        config.configure_connection(conn)
      end
    end

    def ssl_options
      {
        ca_file: config.ssl_ca_file,
        verify: config.ssl_verify,
        verify_mode: config.ssl_verify_mode,
        client_cert: config.ssl_client_cert,
        client_key: config.ssl_client_key
      }
    end

    # Check if the given MIME is a JSON MIME.
    # @param [String] mime MIME
    # @return [Boolean] True if the MIME is application/json
    def json_mime?(mime)
      (mime == '*/*') || !(mime =~ /^Application\/.*json(?!p)(;.*)?/i).nil?
    end

    # Deserialize the response to the given return type.
    #
    # @param [Response] response HTTP response
    # @param [String] return_type the name of the type
    def deserialize(response, return_type)
      body = response.body
      return nil if body.nil? || body.empty?

      # return response body directly for String return type
      return body.to_s if return_type == 'String'

      # ensuring a default content type
      content_type = response.headers['Content-Type'] || 'application/json'

      fail "Content-Type is not supported: #{content_type}" unless json_mime?(content_type)

      begin
        data = JSON.parse("[#{body}]", :symbolize_names => true)[0]
      rescue JSON::ParserError => e
        if %w(String Date Time).include?(return_type)
          data = body
        else
          raise e
        end
      end

      convert_to_type data, return_type
    end

    # Convert data to the given return type.
    # @param [Object] data Data to be converted
    # @param [String] return_type Return type
    # @return [Mixed] Data in a particular type
    def convert_to_type(data, return_type)
      return nil if data.nil?
      case return_type
      when 'String'
        data.to_s
      when 'Integer'
        data.to_i
      when 'Float'
        data.to_f
      when 'Boolean'
        data == true
      when 'Time'
        # parse date time (expecting ISO 8601 format)
        Time.parse data
      when 'Date'
        # parse date time (expecting ISO 8601 format)
        Date.parse data
      when 'Object'
        # generic object (usually a Hash), return directly
        data
      when /\AArray<(.+)>\z/
        sub_type = $1
        data.map { |item| convert_to_type(item, sub_type) }
      when /\AHash\<String, (.+)\>\z/
        sub_type = $1
        {}.tap do |hash|
          data.each { |k, v| hash[k] = convert_to_type(v, sub_type) }
        end
      else
        # models
        XipSignSdk.const_get(return_type).build_from_hash(data)
      end
    end

    def build_request_url(path)
      # Add leading and trailing slashes to path
      path = "/#{path}".gsub(/\/+/, '/')
      @config.base_url + path
    end

    # Sets user agent in HTTP header
    #
    # @param [String] user_agent User agent
    def user_agent=(user_agent)
      @user_agent = user_agent
      @default_headers['User-Agent'] = @user_agent
    end

    # Return Accept header based on an array of accepts provided.
    # @param [Array] accepts array for Accept
    # @return [String] the Accept header (e.g. application/json)
    def select_header_accept(accepts)
      return nil if accepts.nil? || accepts.empty?
      # use JSON when present, otherwise use all of the provided
      json_accept = accepts.find { |s| json_mime?(s) }
      json_accept || accepts.join(',')
    end

    # Return Content-Type header based on an array of content types provided.
    # @param [Array] content_types array for Content-Type
    # @return [String] the Content-Type header  (e.g. application/json)
    def select_header_content_type(content_types)
      # return nil by default
      return if content_types.nil? || content_types.empty?
      # use JSON when present, otherwise use the first one
      json_content_type = content_types.find { |s| json_mime?(s) }
      json_content_type || content_types.first
    end

    # The body of a request: a String as it is, and anything else as JSON, each Time in it written in
    # ISO 8601.
    # @param [Object] model the object to write
    # @return [String]
    def object_to_http_body(model)
      return model if model.nil? || model.is_a?(String)

      written(model).to_json
    end

    private

    def written(value)
      # is_a? and not case, since a Time of Rails, its TimeWithZone, answers is_a?(Time) alone.
      if value.is_a?(Time) then value.iso8601(3)
      elsif value.is_a?(Array) then value.map { |held| written(held) }
      elsif value.is_a?(Hash) then value.transform_values { |held| written(held) }
      elsif value.respond_to?(:to_hash) then written(value.to_hash)
      else value
      end
    end
  end
end
