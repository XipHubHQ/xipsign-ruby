# frozen_string_literal: true

# The client your API key or access token makes, over the generated code.

require 'uri'

module XipSignSdk
  # Calls XipSign's API. Every method of the API is a method of the client, named as the API's
  # document names it. Each request carries your API key, or a connected app's access token, as
  # Authorization, and Xip-Version with the version of the document. A call that makes something takes
  # the Idempotency-Key you make; the client makes up none. No redirect is followed.
  class Client < XipSignApi
    # @param api_key [String] your API key, or the access token of an app a person connected to their
    #   organization
    # @param base_url [String] where the API answers: your key or token is sent to that address alone,
    #   over https, or over http on localhost
    # @yieldparam config [XipSignSdk::Configuration] the client's own settings, before its first
    #   call
    # @raise [ArgumentError] if no key is given that a request can carry, or the base URL isn't
    #   https
    def initialize(api_key, base_url: ORIGIN)
      # A key or a token is printable ASCII with no space, whole.
      unless api_key.is_a?(String) && api_key.b.match?(/\A[!-~]+\z/n)
        raise ArgumentError, 'XipSign needs your API key or access token: ' \
                             "XipSignSdk::Client.new(api_key). Make a key at #{API_KEYS_URL}."
      end

      address = address_of(base_url)
      config = Configuration.new
      yield config if block_given?
      super(KeyedApiClient.new(config, address, bearing(api_key)))
    end

    private

    # Where a client calls, one slash at its end gone: https, or http on this machine, by its name
    # or a loopback address written out, so that no name is looked up.
    def address_of(base_url)
      address = parsed(base_url.to_s.delete_suffix('/'))
      host = address&.host.to_s
      local = host == 'localhost' || host == '[::1]' || host.match?(/\A127(\.[0-9]{1,3}){3}\z/)
      # An address such as //api.xipsign.com has a host and no scheme.
      scheme = address&.scheme.to_s
      safe = !host.empty? && (scheme.casecmp?('https') || (local && scheme.casecmp?('http')))
      raise ArgumentError, 'base_url needs an https address.' unless safe

      address
    end

    def parsed(text)
      URI.parse(text)
    rescue URI::Error
      nil
    end

    # The one place the key or token is kept: inside the function that puts it on a request. No
    # variable of the client holds it, so printing the client shows neither.
    def bearing(api_key)
      ->(headers) { headers['Authorization'] = "Bearer #{api_key}" }
    end
  end

  # Puts the key on a copy of a request's headers, for the API's address alone, and gives the
  # headers back before anything else reads them, so that no response, error or log holds the key.
  class Signer < Faraday::Middleware
    def initialize(app, address, sign)
      super(app)
      @address = address
      @sign = sign
    end

    def call(env)
      check_values(env.request_headers)
      url = env.url
      unless [url.scheme, url.host, url.port] == [@address.scheme.downcase, @address.host, @address.port]
        return @app.call(env)
      end

      unsigned = env.request_headers
      # The client's key would take the place of one a call brought, and the call would act in the
      # client's org without a word. Faraday has made every spelling of the name one by here.
      if unsigned.key?('Authorization')
        raise ArgumentError, 'A call takes no key of its own: make a new XipSignSdk::Client for each key.'
      end

      begin
        env.request_headers = unsigned.dup
        @sign.call(env.request_headers)
        @app.call(env)
      ensure
        env.request_headers = unsigned
      end
    end

    private

    # Each header's value is printable ASCII, from the space to the tilde, which is what the API
    # takes, or nothing is sent: a line break in one would end the header and start another, and not
    # every adapter refuses it. What is read is what would be sent, byte by byte. The words name the
    # header, as a request writes its name, and never its value.
    def check_values(headers)
      headers.each do |name, value|
        next if value.to_s.b.match?(/\A[ -~]*\z/n)

        written = name.split('-').map(&:capitalize).join('-')
        raise ArgumentError, "#{written} needs printable ASCII, with no line break in it."
      end
    end
  end

  # The generated client, calling the client's address with the key and the version on each request.
  class KeyedApiClient < ApiClient
    def initialize(config, address, sign)
      # After the block of Client.new, so that its settings name no other address.
      config.scheme = address.scheme.downcase
      config.host = address.port == address.default_port ? address.host : "#{address.host}:#{address.port}"
      config.base_path = address.path
      super(config)
      default_headers['Xip-Version'] = API_VERSION
      @address = address
      @sign = sign
    end

    def build_connection
      connection = super
      # Last, so that nothing before it, a logger of yours among them, sees the key.
      connection.builder.use(Signer, @address, @sign)
      connection
    end
  end

  private_constant :Signer, :KeyedApiClient
end
