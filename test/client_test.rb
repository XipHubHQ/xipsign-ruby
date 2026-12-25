# frozen_string_literal: true

# The client: it starts only with a key or a token a header can carry, sends it to the API alone,
# keeps it out of everything printed or logged, follows no redirect, reads what the API answers, and
# answers a failure with one error, which keeps the status, and the API's refusal with its headers,
# and nothing else of an answer, and quotes no answer in its message.

require 'test_helper'
require 'logger'
require 'pp'
require 'stringio'

class ClientTest < Minitest::Test
  ID = Answers::ID
  ELSEWHERE = Answers::ELSEWHERE
  REFUSAL = JSON.generate(Answers.refusal('unauthorized'))
  NO_KEY = 'XipSign needs your API key or access token: XipSignSdk::Client.new(api_key). ' \
           'Make a key at https://developer.xipsign.com/console/keys.'

  def envelope_stand_in
    StandIn.answering(200, Answers.envelope)
  end

  # A stand-in that answers an operation with the document's own example of its answer.
  def as_documented(operation_id)
    operation = Contract.load.offered.find { |one| one[:id] == operation_id }
    StandIn.answering(operation[:success], operation[:example])
  end

  def failure_of(&call)
    assert_raises(XipSignSdk::ApiError, &call)
  end

  # Everything an error shows of itself.
  def shown(error)
    [error.message, error.to_s, error.inspect, error.pretty_inspect, error.full_message(highlight: false)].join
  end

  def test_the_client_refuses_to_start_without_a_key_a_header_can_carry_and_shows_none
    [nil, '', '  ', :key, "example-key\n", 'example key', 'example-kéy', "a\tb"].each do |key|
      error = assert_raises(ArgumentError, key.inspect) { XipSignSdk::Client.new(key) }

      assert_equal NO_KEY, error.message, key.inspect
      assert_nil error.cause
    end
  end

  def test_a_base_url_that_is_not_https_is_refused
    [
      'http://api.xipsign.com', 'ftp://api.xipsign.com', 'http://localhost.example.com',
      'http://127.0.0.1.example.com', 'https:api.xipsign.com', 'https:', 'http:', 'https:/envelopes',
      'api.xipsign.com', '//api.xipsign.com', '//localhost', 'not an address', '', nil
    ].each do |address|
      error = assert_raises(ArgumentError, address.inspect) do
        XipSignSdk::Client.new(StandIn::KEY, base_url: address)
      end

      assert_equal 'base_url needs an https address.', error.message, address.inspect
      assert_nil error.cause
    end
  end

  def test_the_client_calls_the_apis_own_address_unless_given_another_and_sends_the_key_there
    usual = envelope_stand_in

    usual.client.get_envelope(ID)

    assert_equal ["https://api.xipsign.com/envelopes/#{ID}"], usual.requests.map(&:url)
    {
      'https://api.example.com/' => 'https://api.example.com/envelopes/',
      'https://api.example.com/v1' => 'https://api.example.com/v1/envelopes/',
      'http://localhost:8080' => 'http://localhost:8080/envelopes/',
      'http://127.0.0.1:3000' => 'http://127.0.0.1:3000/envelopes/',
      'http://[::1]:3000' => 'http://[::1]:3000/envelopes/'
    }.each do |address, expected|
      other = envelope_stand_in

      other.client(base_url: address).get_envelope(ID)

      assert_equal ["#{expected}#{ID}"], other.requests.map(&:url), address
      assert_equal "Bearer #{StandIn::KEY}", other.requests.first.headers['Authorization'], address
    end
  end

  # Over http the key goes in the clear: by Ruby's own client and no proxy but one you set for this
  # client, whatever adapter the app has and whatever proxy its environment names.
  def test_over_http_the_key_goes_by_rubys_own_client_and_your_proxy_or_none
    adapter = Faraday.default_adapter
    proxy = ENV['http_proxy']
    Faraday.default_adapter = :test
    ENV['http_proxy'] = 'http://environment.example.com:3128'

    %w[http://localhost:8080 http://127.0.0.1:3000 http://[::1]:3000].each do |address|
      connection = XipSignSdk::Client.new(StandIn::KEY, base_url: address).api_client.connection

      assert_equal Faraday::Adapter::NetHttp, connection.builder.adapter.klass, address
      assert_nil connection.proxy, address
    end
    yours = XipSignSdk::Client.new(StandIn::KEY, base_url: 'http://localhost:8080') do |config|
      config.proxy = 'http://yours.example.com:3128'
    end
    assert_equal 'yours.example.com', yours.api_client.connection.proxy.uri.host
    usual = XipSignSdk::Client.new(StandIn::KEY).api_client.connection
    assert_equal Faraday::Adapter::Test, usual.builder.adapter.klass
  ensure
    Faraday.default_adapter = adapter
    ENV['http_proxy'] = proxy
  end

  def test_each_request_carries_the_key_the_version_and_the_sdks_name
    stand_in = envelope_stand_in

    stand_in.client.get_envelope(ID)

    headers = stand_in.requests.first.headers
    assert_equal "Bearer #{StandIn::KEY}", headers['Authorization']
    assert_equal XipSignSdk::API_VERSION, headers['Xip-Version']
    assert_equal "xipsign-ruby/#{XipSignSdk::VERSION}", headers['User-Agent']
  end

  def test_a_call_that_brings_a_key_of_its_own_is_refused_before_anything_is_sent
    other = "xipsign_key_test_#{'1' * 32}"
    refused = 'A call takes no key of its own: make a new XipSignSdk::Client for each key.'
    body = XipSignSdk::CreateEnvelope.new(title: 'a', documents: [], recipients: [], expires_at: Answers::AT)
    stand_in = envelope_stand_in
    client = stand_in.client
    calls = ['Authorization', 'authorization', 'AUTHORIZATION', :Authorization, :authorization].map do |name|
      [name, -> { client.create_envelope('one', body, header_params: { name => "Bearer #{other}" }) }]
    end
    theirs = stand_in.client
    theirs.api_client.default_headers['authorization'] = "Bearer #{other}"
    calls << ['a header of every call', -> { theirs.get_envelope(ID) }]

    calls.each do |name, call|
      error = assert_raises(ArgumentError, name.to_s, &call)

      assert_equal refused, error.message, name.to_s
      assert_nil error.cause, name.to_s
      [StandIn::KEY, other].each { |key| refute_includes shown(error), key, name.to_s }
    end
    assert_empty stand_in.requests
  end

  def test_a_call_still_takes_other_headers
    stand_in = envelope_stand_in

    stand_in.client.get_envelope(ID, header_params: { 'X-Request-Source' => 'closing' })

    sent = stand_in.requests.first
    assert_equal 'closing', sent.headers['X-Request-Source']
    assert_equal "Bearer #{StandIn::KEY}", sent.headers['Authorization']
  end

  def test_the_settings_send_the_key_or_token_to_no_other_address
    [StandIn::KEY, 'example-token'].each do |credential|
      stand_in = envelope_stand_in
      client = stand_in.client(credential) do |config|
        config.scheme = 'http'
        config.host = 'api.example.com'
        config.base_path = '/elsewhere'
      end

      client.get_envelope(ID)

      assert_equal ["https://api.xipsign.com/envelopes/#{ID}"], stand_in.requests.map(&:url), credential
    end
  end

  def test_a_request_changed_to_another_address_goes_without_the_key_or_token
    addresses = %w[http://api.xipsign.com https://api.xipsign.com.example.com https://api.xipsign.com:8443
                   https://example.com]
    [StandIn::KEY, 'example-token'].product(addresses).each do |credential, address|
      stand_in = envelope_stand_in
      elsewhere = Class.new(Faraday::Middleware) do
        define_method(:call) do |env|
          env.url = URI.parse("#{address}/envelopes")
          @app.call(env)
        end
      end

      stand_in.client(credential) { |config| config.use(elsewhere) }.get_envelope(ID)

      assert_nil stand_in.requests.first.headers['Authorization'], address
    end
  end

  def test_each_client_keeps_its_key_to_itself
    a = envelope_stand_in
    b = envelope_stand_in

    a.client('key-a').get_envelope(ID)
    b.client('key-b').get_envelope(ID)

    assert_equal 'Bearer key-a', a.requests.first.headers['Authorization']
    assert_equal 'Bearer key-b', b.requests.first.headers['Authorization']
  end

  def test_each_wait_of_a_call_is_120_seconds_unless_the_client_is_given_another_timeout
    usual = envelope_stand_in
    own = envelope_stand_in

    usual.client.get_envelope(ID)
    own.client { |config| config.timeout = 5 }.get_envelope(ID)

    assert_equal 120, usual.requests.first.timeout
    assert_equal 5, own.requests.first.timeout
  end

  def test_the_client_shows_no_key_when_printed
    client = envelope_stand_in.client('example-key')
    client.get_envelope(ID)

    [client, XipSignSdk::Client.new('example-key')].each do |made|
      [made.inspect, made.pretty_inspect, made.api_client.inspect, made.api_client.config.inspect].each do |printed|
        refute_includes printed, 'example-key'
      end
    end
  end

  def test_a_logger_of_yours_never_sees_the_key_or_token
    %w[example-key example-token].each do |credential|
      log = StringIO.new
      stand_in = envelope_stand_in
      client = stand_in.client(credential) do |config|
        config.configure_faraday_connection do |connection|
          connection.response(:logger, Logger.new(log), headers: true, bodies: true)
        end
      end

      client.get_envelope(ID)

      assert_equal "Bearer #{credential}", stand_in.requests.first.headers['Authorization']
      assert_includes log.string, 'api.xipsign.com'
      refute_includes log.string, credential
    end
  end

  def test_a_connected_apps_token_goes_as_a_key_does_and_no_print_or_error_shows_it
    granted = as_documented('getConnection')
    refused = StandIn.answering(401, REFUSAL)
    client = granted.client('example-token')

    client.get_connection
    error = failure_of { refused.client('example-token').get_connection }

    assert_equal 'Bearer example-token', granted.requests.first.headers['Authorization']
    [client.inspect, client.pretty_inspect, client.api_client.inspect, client.api_client.config.inspect,
     shown(error)].each do |printed|
      refute_includes printed, 'example-token'
    end
  end

  def test_an_id_that_would_name_another_route_is_refused_before_anything_is_sent
    calls = {
      'get_envelope' => ->(c, id) { c.get_envelope(id) },
      'get_sealed_copy' => ->(c, id) { c.get_sealed_copy(id) },
      'void_envelope' => ->(c, id) { c.void_envelope(id, 'a') },
      'create_signing_session' => lambda { |c, id|
        c.create_signing_session(id, 'a', XipSignSdk::CreateSigningSession.new(recipient_id: ID, origin: 'https://app.lender.example'))
      },
      'create_envelope_from_template' => lambda { |c, id|
        body = XipSignSdk::CreateEnvelopeFromTemplate.new(title: 'a', recipients: [], expires_at: Answers::AT)
        c.create_envelope_from_template(id, 'a', body)
      },
      'get_signing_request' => ->(c, id) { c.get_signing_request(id) },
      'sign_signing_request' => ->(c, id) { c.sign_signing_request(id, 'a', XipSignSdk::SignSigningRequest.new) },
      'delete_webhook' => ->(c, id) { c.delete_webhook(id) }
    }
    stand_in = envelope_stand_in
    client = stand_in.client

    calls.each do |name, call|
      [nil, '', '.', '..'].each do |id|
        error = assert_raises(ArgumentError, "#{name} #{id.inspect}") { call.call(client, id) }

        assert_equal "#{name} needs an id.", error.message
      end
    end

    assert_empty stand_in.requests
  end

  # The seven calls that take an Idempotency-Key, by their names.
  KEY_CALLS = {
    'create_draft' => ->(c, key) { c.create_draft(key, nil) },
    'create_envelope' => ->(c, key) { c.create_envelope(key, nil) },
    'create_envelope_from_template' => ->(c, key) { c.create_envelope_from_template(ID, key, nil) },
    'create_signing_session' => ->(c, key) { c.create_signing_session(ID, key, nil) },
    'create_webhook' => ->(c, key) { c.create_webhook(key, nil) },
    'sign_signing_request' => ->(c, key) { c.sign_signing_request(ID, key, nil) },
    'void_envelope' => ->(c, key) { c.void_envelope(ID, key) }
  }.freeze

  # A line break inside a key, one at its end, a character past ASCII, a tab, and the one character
  # past the tilde.
  UNSENDABLE_KEYS = ["order-17\r\nX-Added: 1", "order-17\n", "commande-d\u00e9j\u00e0", "order\t17",
                     "order-17\u007f"].freeze

  # The stand-in's adapter checks no header, so this holds whatever adapter an app sends with. The
  # words are the whole message, so it holds nothing of the key.
  def test_a_key_that_is_not_printable_ascii_is_refused_and_nothing_is_sent
    refused = 'Idempotency-Key needs printable ASCII, with no line break in it.'
    stand_in = envelope_stand_in
    client = stand_in.client

    KEY_CALLS.each do |name, call|
      UNSENDABLE_KEYS.each do |key|
        error = assert_raises(ArgumentError, "#{name} #{key.inspect}") { call.call(client, key) }

        assert_equal refused, error.message, "#{name} #{key.inspect}"
        assert_nil error.cause
      end
    end

    assert_empty stand_in.requests
  end

  # The space and the tilde are the first and the last character a key may hold, and a key in quotes
  # is sent with its quotes.
  def test_a_key_of_printable_ascii_is_sent_as_it_is
    ['"order 17"', 'order-17 ~'].each do |key|
      stand_in = StandIn.answering(401, REFUSAL)

      failure_of { stand_in.client.void_envelope(ID, key) }

      assert_equal key, stand_in.requests.first.headers['Idempotency-Key']
    end
  end

  def test_every_other_header_is_held_to_the_same_rule_one_from_a_middleware_of_yours_too
    stand_in = envelope_stand_in
    brought = assert_raises(ArgumentError) do
      stand_in.client.get_envelope(ID, header_params: { 'X-Request-Source' => "closing\nX-Added: 1" })
    end
    adds = Class.new(Faraday::Middleware) do
      define_method(:call) do |env|
        env.request_headers['X-Added'] = "closing\r\n"
        @app.call(env)
      end
    end
    added = assert_raises(ArgumentError) { stand_in.client { |config| config.use(adds) }.get_envelope(ID) }

    assert_equal 'X-Request-Source needs printable ASCII, with no line break in it.', brought.message
    assert_equal 'X-Added needs printable ASCII, with no line break in it.', added.message
    assert_empty stand_in.requests
  end

  def test_a_redirect_is_not_followed
    stand_in = StandIn.answering(302, '', { 'Location' => 'https://api.example.com/envelopes' })

    error = failure_of { stand_in.client.get_envelope(ID) }

    assert_equal 302, error.code
    assert_nil error.refusal
    assert_equal 1, stand_in.requests.size
  end

  def test_a_refusal_is_read_in_the_apis_words
    stand_in = StandIn.answering(401, REFUSAL)

    error = failure_of { stand_in.client('example-key').get_envelope(ID) }

    assert_equal 401, error.code
    assert_instance_of XipSignSdk::ErrorBody, error.refusal
    assert_equal 'unauthorized', error.refusal.error.code
    assert_equal ID, error.refusal.error.request_id
    assert_equal REFUSAL, error.response_body
    assert_equal 'HTTP status code: 401', error.message
    refute_includes shown(error), 'The API key is not valid.'
    refute_includes shown(error), 'example-key'
  end

  def test_a_refusals_headers_say_how_long_to_wait
    [429, 503].each do |status|
      stand_in = StandIn.answering(status, REFUSAL, { 'Retry-After' => '30' })

      error = failure_of { stand_in.client.get_envelope(ID) }

      assert_equal '30', error.response_headers['Retry-After']
      assert_equal "HTTP status code: #{status}", error.message
    end
  end

  def test_an_answer_that_is_no_refusal_leaves_nothing_but_its_status
    bodies = [
      '', 'null', '[]', '{}', '<html>signature=example</html>', '{"message":"signature=example"}',
      '{"error":{"code":"signature=example"}}', '{"error":"signature=example"}', "#{REFUSAL} signature=example",
      '{"error":{"code":"a","message":1,"request_id":"signature=example"}}',
      '{"error":{"code":{"a":"signature=example"},"message":"b","request_id":"c"}}'
    ]
    [301, 307, 400, 401, 404, 429, 500, 502, 503].each do |status|
      bodies.each do |body|
        stand_in = StandIn.answering(status, body, { 'Location' => ELSEWHERE })

        error = failure_of { stand_in.client.get_envelope(ID) }

        assert_equal status, error.code, body
        assert_equal "HTTP status code: #{status}", error.message, body
        assert_nil error.refusal, body
        assert_nil error.response_headers, body
        assert_nil error.response_body, body
        assert_nil error.cause, body
        refute_includes shown(error), 'signature=example', body
      end
    end
  end

  def test_a_call_that_gets_no_answer_raises_an_error_with_no_code_and_no_cause
    [Faraday::TimeoutError, Faraday::ConnectionFailed, Faraday::SSLError].each do |failure|
      stand_in = StandIn.new { |_sent| raise failure, 'signature=example' }

      error = failure_of { stand_in.client('example-key').get_envelope(ID) }

      assert_nil error.code
      assert_nil error.refusal
      assert_nil error.cause
      refute_includes shown(error), 'signature=example'
      refute_includes shown(error), 'example-key'
    end
  end

  def test_an_answer_that_cant_be_read_is_quoted_by_no_error
    trailed = "#{JSON.generate(Answers.envelope)} signature=example"
    listed = "#{JSON.generate(Answers.envelope)},\"signature=example\""
    no_time = JSON.generate(Answers.envelope('created_at' => 'signature=example'))
    no_title = JSON.generate(Answers.envelope.except('title').merge('note' => 'signature=example'))
    ['<html>signature=example</html>', trailed, listed, no_time, no_title, '', 'null', '"signature=example"'].each do |body|
      stand_in = StandIn.answering(200, body)

      error = failure_of { stand_in.client.get_envelope(ID) }

      assert_equal 200, error.code, body
      assert_includes error.message, "The answer couldn't be read.", body
      assert_nil error.response_body, body
      assert_nil error.cause, body
      refute_includes shown(error), 'signature=example', body
    end
  end

  def test_a_member_of_another_json_type_is_not_read
    envelope = Answers.envelope
    page = JSON.parse(Contract.load.offered.find { |one| one[:id] == 'listEnvelopes' }[:example])
    wrong = {
      'a string for an integer' => envelope.merge('documents' => [envelope['documents'][0].merge('size_bytes' => '1')]),
      'a number for a string' => envelope.merge('title' => 1),
      'a word for a time' => envelope.merge('created_at' => 'tomorrow'),
      'a day no month has' => envelope.merge('created_at' => '2026-02-30T14:02:11Z'),
      'an object for a list' => envelope.merge('recipients' => envelope['recipients'][0]),
      'a string for an object' => envelope.merge('sealed_copy' => 'copy'),
      'nil in a list' => envelope.merge('recipients' => [nil])
    }.map { |what, body| [what, body, ->(client) { client.get_envelope(ID) }] }
    wrong << ['"false" for a boolean', page.merge('has_more' => 'false'), ->(client) { client.list_envelopes }]

    wrong.each do |what, body, call|
      error = failure_of { call.call(StandIn.answering(200, body).client) }

      assert_includes error.message, "The answer couldn't be read.", what
    end
  end

  def test_a_time_is_read_with_an_offset_and_a_fraction
    stand_in = StandIn.answering(200, Answers.envelope('created_at' => '2026-12-10T09:02:11.5-05:00'))

    assert_equal Time.utc(2026, 12, 10, 14, 2, 11.5r), stand_in.client.get_envelope(ID).created_at
  end

  def test_an_answer_that_gains_a_member_and_a_value_is_read
    recipient = Answers.envelope['recipients'][0].merge('role' => 'witness', 'status' => 'waiting')
    body = Answers.envelope('status' => 'shelved', 'color' => 'red', 'recipients' => [recipient])
    stand_in = StandIn.answering(200, body)

    envelope = stand_in.client.get_envelope(ID)

    assert_equal 'shelved', envelope.status
    assert_equal %w[witness waiting], [envelope.recipients[0].role, envelope.recipients[0].status]
  end

  def test_a_refusal_with_a_code_the_sdk_does_not_know_is_read
    stand_in = StandIn.answering(422, Answers.refusal('shelf_full'))

    error = failure_of { stand_in.client.get_envelope(ID) }

    assert_equal 'shelf_full', error.refusal.error.code
  end

  # A call with nothing to answer goes through with a 204 alone.
  def test_a_webhook_is_deleted_by_a_204_alone
    gone = StandIn.answering(204, '')

    assert_nil gone.client.delete_webhook(ID)
    assert_equal ["https://api.xipsign.com/webhooks/#{ID}"], gone.requests.map(&:url)
    [[200, ''], [200, '<html>signature=example</html>'], [200, '{}'], [202, '']].each do |status, body|
      error = failure_of { StandIn.answering(status, body).client.delete_webhook(ID) }

      assert_equal status, error.code, body
      assert_includes error.message, "The answer couldn't be read.", body
      assert_nil error.response_body, body
      assert_nil error.cause, body
      refute_includes shown(error), 'signature=example', body
    end
  end

  def test_each_kind_of_field_and_what_a_signer_fills_in_are_sent_as_the_document_takes_them
    document = Contract.load
    # A field's recipient, document and shown_when field count from 1.
    at = { recipient: 1, document: 1, page: 1, x: 72, y: 640, width: 180, height: 48 }
    extras = {
      'signature' => {}, 'initials' => {}, 'date' => {}, 'name' => {},
      'text' => { value: 'Unit 4' },
      'checkbox' => { value: true },
      'attachment' => { label: 'Proof of address', shown_when: { field: 6, checked: true } }
    }
    fields = extras.map { |kind, extra| XipSignSdk::CreateEnvelopeFieldsInner.new(at.merge(extra, kind: kind)) }
    envelope = XipSignSdk::CreateEnvelope.new(
      title: 'a',
      documents: [{ name: 'a.pdf', content_type: 'application/pdf', content_base64: 'JVBERg==' }],
      recipients: [{ name: 'Jordan Reyes', email: 'jordan.reyes@example.com', role: 'signer' },
                   { name: 'Alex Kim', email: 'alex.kim@example.com', role: 'approver' }],
      fields: fields,
      expires_at: Answers::AT
    )
    filled = XipSignSdk::SignSigningRequest.new(
      instruction: 'Sign the closing agreement.',
      fields: [XipSignSdk::SignSigningRequestFieldsInner.new(field: ID, text: 'Unit 4'),
               XipSignSdk::SignSigningRequestFieldsInner.new(field: ID, checked: false)]
    )
    sending = as_documented('createEnvelope')
    signing = as_documented('signSigningRequest')

    sending.client.create_envelope('a', envelope)
    signing.client.sign_signing_request(ID, 'a', filled)

    assert_equal ['createEnvelope', []], document.read_request(sending.requests.first, XipSignSdk::API_VERSION)
    assert_equal ['signSigningRequest', []], document.read_request(signing.requests.first, XipSignSdk::API_VERSION)
    assert_equal [{ 'field' => ID, 'text' => 'Unit 4' }, { 'field' => ID, 'checked' => false }],
                 JSON.parse(signing.requests.first.body)['fields']
  end

  def test_a_recipients_host_is_sent_with_an_envelope_and_from_a_template
    document = Contract.load
    recipient = { name: 'Jordan Reyes', email: 'jordan.reyes@example.com', host_email: 'alex.kim@example.com' }
    envelope = XipSignSdk::CreateEnvelope.new(
      title: 'a',
      documents: [{ name: 'a.pdf', content_type: 'application/pdf', content_base64: 'JVBERg==' }],
      recipients: [XipSignSdk::CreateEnvelopeRecipientsInner.new(recipient)],
      expires_at: Answers::AT
    )
    templated = XipSignSdk::CreateEnvelopeFromTemplate.new(
      title: 'a',
      recipients: [XipSignSdk::CreateEnvelopeFromTemplateRecipientsInner.new(recipient)],
      expires_at: Answers::AT
    )
    sending = as_documented('createEnvelope')
    filling = as_documented('createEnvelopeFromTemplate')

    sending.client.create_envelope('a', envelope)
    filling.client.create_envelope_from_template(ID, 'a', templated)

    { 'createEnvelope' => sending, 'createEnvelopeFromTemplate' => filling }.each do |id, stand_in|
      sent = stand_in.requests.first
      assert_equal [id, []], document.read_request(sent, XipSignSdk::API_VERSION)
      assert_equal 'alex.kim@example.com', JSON.parse(sent.body)['recipients'][0]['host_email'], id
    end
  end

  def test_a_recipients_host_approval_and_hand_over_are_read
    recipient = Answers.envelope['recipients'][0]
    approver = recipient.merge('role' => 'approver', 'status' => 'approved', 'approved_at' => Answers::AT)
    handed = recipient.merge('status' => 'handed_off', 'host_email' => 'alex.kim@example.com',
                             'handed_off_at' => Answers::AT, 'handed_off_to' => ID)
    stand_in = StandIn.answering(200, Answers.envelope('recipients' => [approver, handed]))

    approved, passed = stand_in.client.get_envelope(ID).recipients

    at = Time.utc(2026, 12, 10, 14, 2, 11)
    assert_equal ['approver', 'approved', at], [approved.role, approved.status, approved.approved_at]
    assert_equal ['handed_off', 'alex.kim@example.com', at, ID],
                 [passed.status, passed.host_email, passed.handed_off_at, passed.handed_off_to]
  end

  # The document's example of a signing request, with what it shows as filled in set to these values.
  def signing_request_with(*values)
    operation = Contract.load.offered.find { |one| one[:id] == 'getSigningRequest' }
    request = JSON.parse(operation[:example])
    request['filled'] = values.map { |value| request['filled'][0].merge('value' => value) }
    request
  end

  def filled_values(*values)
    stand_in = StandIn.answering(200, signing_request_with(*values))
    stand_in.client.get_signing_request(ID).filled.map(&:value)
  end

  def test_a_fields_kind_added_later_is_read
    request = signing_request_with({ 'kind' => 'text', 'text' => 'a' })
    request['fields'][0]['kind'] = 'stamp'
    request['filled'][0]['kind'] = 'stamp'

    read = StandIn.answering(200, request).client.get_signing_request(ID)

    assert_equal %w[stamp stamp], [read.fields[0].kind, read.filled[0].kind]
  end

  def test_what_is_filled_in_is_read_by_its_kind
    sha = 'a' * 64
    text, day, checkbox, file, mark = filled_values(
      { 'kind' => 'text', 'text' => '$250,000' },
      { 'kind' => 'day', 'day' => '2026-12-10' },
      { 'kind' => 'checkbox', 'checked' => false },
      { 'kind' => 'file', 'name' => 'Proof.pdf' },
      { 'kind' => 'mark', 'mark_sha256' => sha, 'signer' => { 'name' => 'Jordan Reyes' } }
    )

    assert_equal '$250,000', text.text
    assert_equal Date.new(2026, 12, 10), day.day
    assert_equal false, checkbox.checked
    assert_equal 'Proof.pdf', file.name
    assert_equal [sha, 'Jordan Reyes'], [mark.mark_sha256, mark.signer.name]
    assert_equal({ kind: 'text', text: '$250,000' }, text.to_hash)
  end

  def test_a_filled_value_of_a_kind_added_later_is_handed_on_as_it_came
    came = { 'kind' => 'stamp', 'day' => 5, 'seal' => { 'by' => 'the county' } }

    value, = filled_values(came)

    assert_equal 'stamp', value.kind
    assert_nil value.day
    assert_equal({ kind: 'stamp', day: 5, seal: { by: 'the county' } }, value.answered)
    assert_equal value.answered, value.to_hash
    assert_includes value.to_s, 'the county'
    refute_equal value, filled_values(came.merge('day' => 6)).first
  end

  def test_a_filled_value_that_is_not_its_kinds_is_not_read
    [
      { 'text' => 'a' }, { 'kind' => 5 }, { 'kind' => 'text' }, { 'kind' => 'text', 'text' => nil },
      { 'kind' => 'text', 'text' => 5 }, { 'kind' => 'checkbox', 'checked' => 'false' },
      { 'kind' => 'day', 'day' => '2026-02-30' }, { 'kind' => 'mark', 'mark_sha256' => 'a' * 64 }
    ].each do |value|
      error = failure_of { filled_values(value) }

      assert_includes error.message, "The answer couldn't be read.", value.inspect
    end
  end

  def test_a_subclass_of_a_model_that_holds_a_credential_prints_it_as_the_model_does
    mine = Class.new(XipSignSdk::SealedCopyDownload).build_from_hash(
      'url' => ELSEWHERE, 'expires_at' => Answers::AT, 'size_bytes' => 1, 'sha256' => '0' * 64,
      'sealed_at' => Answers::AT
    )

    refute_includes mine.inspect, 'signature=example'
    assert_includes mine.to_json, 'signature=example'
  end

  def test_the_credentials_a_signing_request_and_a_new_webhook_carry_are_not_printed
    request = signing_request_with
    request['documents'][0]['link']['url'] = ELSEWHERE
    secret = "whsec_#{'A' * 43}="
    webhook = { 'id' => ID, 'url' => 'https://hooks.example.com/xipsign', 'events' => ['envelope.completed'],
                'created_at' => Answers::AT, 'secret' => secret }

    read = XipSignSdk::SigningRequest.build_from_hash(request)
    made = XipSignSdk::WebhookCreated.build_from_hash(webhook)

    [read, read.documents[0], read.documents[0].link].each do |held|
      [held.inspect, held.to_s, held.pretty_inspect, [held].inspect].each do |printed|
        refute_includes printed, 'signature=example', held.class.name
      end
      assert_includes held.to_json, 'signature=example', held.class.name
    end
    [made.inspect, made.to_s, made.pretty_inspect, [made].inspect].each do |printed|
      refute_includes printed, secret
      assert_includes printed, 'https://hooks.example.com/xipsign'
    end
    assert_equal secret, made.secret
    assert_includes made.to_json, secret
  end

  def test_a_size_past_thirty_two_bits_is_read
    size = 5_000_000_000
    copy = { 'size_bytes' => size, 'sha256' => '0' * 64, 'sealed_at' => Answers::AT }
    stand_in = StandIn.answering(200, Answers.envelope('sealed_copy' => copy))

    assert_equal size, stand_in.client.get_envelope(ID).sealed_copy.size_bytes
  end

  # An address that is its own credential.
  def test_an_address_that_opens_what_it_names_is_not_printed
    held = {
      XipSignSdk::SealedCopyDownload => { 'url' => ELSEWHERE, 'expires_at' => Answers::AT, 'size_bytes' => 1,
                                          'sha256' => '0' * 64, 'sealed_at' => Answers::AT },
      XipSignSdk::SigningSession => { 'id' => ID, 'envelope_id' => ID, 'recipient_id' => ID,
                                      'origin' => 'https://app.lender.example', 'embed_url' => ELSEWHERE,
                                      'expires_at' => Answers::AT },
      XipSignSdk::DraftCreated => { 'id' => ID, 'prepare_url' => ELSEWHERE, 'expires_at' => Answers::AT }
    }

    held.each do |model, answer|
      read = model.build_from_hash(answer)

      [read.inspect, read.to_s, read.pretty_inspect, [read].inspect].each do |printed|
        refute_includes printed, 'signature=example', model.name
      end
      assert_includes read.to_json, 'signature=example', model.name
      assert_includes read.to_hash.values, ELSEWHERE, model.name
    end
  end

  def test_a_time_is_sent_in_the_apis_form_with_its_own_offset
    # Pairs, since two times of one instant are one key of a Hash.
    [[Time.utc(2027, 1, 9, 14, 2, 11), '2027-01-09T14:02:11.000Z'],
     [Time.new(2027, 1, 9, 9, 2, 11, '-05:00'), '2027-01-09T09:02:11.000-05:00']].each do |time, written|
      stand_in = as_documented('createEnvelopeFromTemplate')
      body = XipSignSdk::CreateEnvelopeFromTemplate.new(title: 'a', recipients: [], expires_at: time)

      stand_in.client.create_envelope_from_template(ID, 'a', body)

      assert_equal written, JSON.parse(stand_in.requests.first.body)['expires_at']
    end
  end

  def test_a_model_takes_a_hash_of_its_members_alone
    assert_equal 'CreateEnvelope takes a Hash.',
                 assert_raises(ArgumentError) { XipSignSdk::CreateEnvelope.new('a') }.message
    assert_equal "`titel` isn't a member of CreateEnvelope.",
                 assert_raises(ArgumentError) { XipSignSdk::CreateEnvelope.new(titel: 'a') }.message
    assert_equal 'SearchEnvelopes needs q.',
                 assert_raises(ArgumentError) { XipSignSdk::SearchEnvelopes.new }.message
    assert_equal 'SearchEnvelopes needs q.',
                 assert_raises(ArgumentError) { XipSignSdk::SearchEnvelopes.new(q: nil) }.message
  end

  def test_a_list_is_sent_as_it_is_given
    given = { title: 'a', documents: [], expires_at: Answers::AT }
    [[nil, { name: 'Jordan Reyes' }], 'Jordan Reyes'].each do |recipients|
      body = XipSignSdk::CreateEnvelope.new(given.merge(recipients: recipients))
      stand_in = as_documented('createEnvelope')

      stand_in.client.create_envelope('a', body)

      sent = JSON.parse(stand_in.requests.first.body)['recipients']
      assert_equal JSON.parse(JSON.generate(recipients)), sent
    end
  end
end
