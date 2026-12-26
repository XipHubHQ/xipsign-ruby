# frozen_string_literal: true

# Each of the SDK's calls sends the request the API's document asks for: its method and path on the
# document's server, the client's key or token as a bearer token, the version, and every parameter
# and body as the document's schemas take them. Each request a call sends is read against the document itself. The
# stand-in answers each with the document's own example, which the SDK reads. A member the document
# requires is taken as null where the document lets it be null, and refused otherwise, as a missing
# one is.

require 'test_helper'
require 'time'

class ContractTest < Minitest::Test
  ID = Answers::ID
  # An access token of a shape a header carries, which opens nothing.
  TOKEN = 'example-token'

  # The model each operation answers with.
  ANSWERS = {
    'createDraft' => XipSignSdk::DraftCreated,
    'createEnvelope' => XipSignSdk::EnvelopeCreated,
    'createEnvelopeFromTemplate' => XipSignSdk::EnvelopeCreated,
    'createSigningSession' => XipSignSdk::SigningSession,
    'convertDocument' => XipSignSdk::ConvertedDocument,
    'createWebhook' => XipSignSdk::WebhookCreated,
    # Answers nothing: a 204.
    'deleteWebhook' => NilClass,
    'getConnection' => XipSignSdk::Connection,
    'getEnvelope' => XipSignSdk::Envelope,
    'getSealedCopy' => XipSignSdk::SealedCopyDownload,
    'getSigningRequest' => XipSignSdk::SigningRequest,
    'listEnvelopes' => XipSignSdk::EnvelopePage,
    'listSigningRequests' => XipSignSdk::SigningRequestPage,
    'searchEnvelopes' => XipSignSdk::EnvelopePage,
    'signSigningRequest' => XipSignSdk::Signed,
    'voidEnvelope' => XipSignSdk::EnvelopeVoided
  }.freeze

  # One request of each operation, with arguments the document takes and, where it takes a body, the
  # document's example of it.
  def calls
    body = ->(example, model) { model.build_from_hash(JSON.parse(example)) }
    {
      'listEnvelopes' => lambda { |c, _|
        c.list_envelopes(state: 'completed', starting_after: 'cursor', limit: 20)
      },
      'searchEnvelopes' => ->(c, x) { c.search_envelopes(body.call(x, XipSignSdk::SearchEnvelopes)) },
      'getEnvelope' => ->(c, _) { c.get_envelope(ID) },
      'getSealedCopy' => ->(c, _) { c.get_sealed_copy(ID) },
      'voidEnvelope' => ->(c, _) { c.void_envelope(ID, 'void-1') },
      'convertDocument' => ->(c, x) { c.convert_document(body.call(x, XipSignSdk::ConvertDocument)) },
      'createEnvelope' => ->(c, x) { c.create_envelope('create-1', body.call(x, XipSignSdk::CreateEnvelope)) },
      'createSigningSession' => lambda { |c, x|
        c.create_signing_session(ID, 'session-1', body.call(x, XipSignSdk::CreateSigningSession))
      },
      'createEnvelopeFromTemplate' => lambda { |c, x|
        c.create_envelope_from_template(ID, 'template-1', body.call(x, XipSignSdk::CreateEnvelopeFromTemplate))
      },
      'createDraft' => ->(c, x) { c.create_draft('draft-1', body.call(x, XipSignSdk::CreateDraft)) },
      'getConnection' => ->(c, _) { c.get_connection },
      'listSigningRequests' => ->(c, _) { c.list_signing_requests(starting_after: 'cursor', limit: 20) },
      'getSigningRequest' => ->(c, _) { c.get_signing_request(ID) },
      'signSigningRequest' => lambda { |c, x|
        c.sign_signing_request(ID, 'sign-1', body.call(x, XipSignSdk::SignSigningRequest))
      },
      'createWebhook' => ->(c, x) { c.create_webhook('webhook-1', body.call(x, XipSignSdk::CreateWebhook)) },
      'deleteWebhook' => ->(c, _) { c.delete_webhook(ID) }
    }
  end

  def method_of(operation_id)
    operation_id.gsub(/([a-z0-9])([A-Z])/, '\1_\2').downcase
  end

  def test_the_sdk_has_a_call_for_every_operation_it_offers_and_no_other
    offered = Contract.load.offered.map { |operation| operation[:id] }.sort

    assert_equal offered, calls.keys.sort
    assert_equal offered, ANSWERS.keys.sort
    generated = XipSignSdk::XipSignApi.public_instance_methods(false)
                                      .map(&:to_s)
                                      .grep(/_with_http_info\z/)
                                      .map { |name| name.delete_suffix('_with_http_info') }
    assert_equal offered.map { |id| method_of(id) }.sort, generated.sort
  end

  def test_the_calls_that_take_a_connected_apps_token_are_these_six
    taking = Contract.load.offered.select { |operation| operation[:takes_token] }

    assert_equal %w[createWebhook deleteWebhook getConnection getSigningRequest listSigningRequests signSigningRequest],
                 taking.map { |operation| operation[:id] }.sort
  end

  def test_the_version_the_sdk_names_is_the_one_xip_version_takes
    document = Contract.load

    assert_equal document.version, XipSignSdk::API_VERSION
    document.offered.each do |operation|
      assert_empty document.version_refused(operation, XipSignSdk::API_VERSION), operation[:id]
    end
  end

  def test_each_call_sends_its_request_as_the_document_asks_and_reads_its_example
    document = Contract.load
    all = calls
    document.offered.each do |operation|
      id = operation[:id]
      stand_in = StandIn.answering(operation[:success], operation[:example])
      credential = operation[:takes_token] ? TOKEN : StandIn::KEY

      answered = all.fetch(id).call(stand_in.client(credential), operation[:request_example])

      assert_instance_of ANSWERS.fetch(id), answered, id
      assert_equal 1, stand_in.requests.size, id
      sent = stand_in.requests.first
      assert_equal "Bearer #{credential}", sent.headers['Authorization'], id
      assert_equal [id, []], document.read_request(sent, XipSignSdk::API_VERSION), id
      assert_empty document.read_answer(operation, operation[:success], operation[:example]), id
    end
  end

  def test_each_body_the_webhooks_post_is_typed_by_the_sdk
    document = Contract.load

    assert_equal %w[envelope.completed envelope.declined envelope.expired envelope.voided recipient.approved
                    recipient.handed_off recipient.signed],
                 document.webhooks.keys
    document.webhooks.each_key do |name|
      example = JSON.parse(document.webhook_examples[name])

      event = XipSignSdk::WebhookEvent.build_from_hash(example)

      assert_instance_of XipSignSdk::Envelope, event.data, name
      assert_equal name, event.type
      assert_empty document.check(document.webhooks[name], as_read(event.to_hash, example), name), name
    end
  end

  def test_a_required_member_is_null_only_where_the_document_lets_it_be
    document = Contract.load
    read = document.offered.reject { |operation| operation[:example].empty? }.map do |operation|
      [operation[:id], ANSWERS.fetch(operation[:id]),
       raw.dig('paths', operation[:path], operation[:method].downcase, 'responses', operation[:success].to_s,
               'content', 'application/json', 'schema'),
       JSON.parse(operation[:example])]
    end
    document.webhooks.each_key do |name|
      read << [name, XipSignSdk::WebhookEvent, document.webhooks[name], JSON.parse(document.webhook_examples[name])]
    end
    nullable = 0

    read.each do |name, model, schema, example|
      required_of(schema, example).each do |path, member, lets_null|
        # An event is never refused for its recipient_id, which webhook_test.rb holds.
        next if member == 'recipient_id' && model == XipSignSdk::WebhookEvent

        at = "#{name} #{[*path, member].join('.')}"
        without = copy(example)
        without.dig_or_self(path).delete(member)
        assert_raises(ArgumentError, "#{at} missing") { model.build_from_hash(without) }

        empty = copy(example)
        empty.dig_or_self(path)[member] = nil
        if lets_null
          nullable += 1
          assert model.build_from_hash(empty), "#{at} null"
        else
          assert_raises(ArgumentError, "#{at} null") { model.build_from_hash(empty) }
        end
      end
    end

    assert_operator nullable, :>, 0, 'the walk reaches members that may be null'
  end

  # The reader is held to failing too: each thing the document refuses in a request or an answer is
  # refused, by name, so that a spec reading the SDK's requests as fitting can fail.

  def test_the_reader_refuses_what_a_request_gets_wrong
    sent = StandIn::Sent.new(method: :get,
                             url: 'https://api.xipsign.com/envelopes?limit=101&sort=title',
                             headers: { 'Xip-Version' => '2025-01-01' }, body: nil)

    id, refused = Contract.load.read_request(sent, XipSignSdk::API_VERSION)

    assert_equal 'listEnvelopes', id
    assert_equal ['Authorization is not one bearer token',
                  "Xip-Version is not #{XipSignSdk::API_VERSION}",
                  'query limit is past its maximum of 100',
                  'header Xip-Version is "2025-01-01", none of ["2026-09-26"]',
                  'query sort is no parameter of listEnvelopes'].sort, refused.sort
  end

  def test_the_reader_refuses_what_an_answer_gets_wrong
    document = Contract.load
    get_envelope = document.offered.find { |operation| operation[:id] == 'getEnvelope' }

    refused = document.read_answer(get_envelope, 200, JSON.generate({ 'id' => ID, 'x' => 1 }))

    assert_includes refused, 'answer.title is missing'
    assert_includes refused, 'answer.x is no member it takes'
  end

  def test_the_answers_the_specs_are_given_are_the_documents
    document = Contract.load
    get_envelope = document.offered.find { |operation| operation[:id] == 'getEnvelope' }

    assert_empty document.read_answer(get_envelope, 200, JSON.generate(Answers.envelope))
    assert_empty document.read_answer(get_envelope, 401, JSON.generate(Answers.refusal('unauthorized')))
  end

  def test_the_reader_refuses_a_schema_keyword_it_does_not_read
    assert_equal ['value: the contract reads no multipleOf, which its schema gives'],
                 Contract.load.check({ 'multipleOf' => 2 }, 4, 'value')
  end

  private

  def raw
    @raw ||= JSON.parse(File.read(File.expand_path('../openapi.json', __dir__), encoding: 'UTF-8'))
  end

  # Each required member the example holds, as the document's schema names it: where it is, its name,
  # and whether the schema lets it be null.
  def required_of(schema, value, path = [])
    schema = raw.dig(*schema['$ref'].delete_prefix('#/').split('/')) while schema.key?('$ref')
    return [] if value.nil?

    schema = schema['anyOf'].first if schema.key?('anyOf')
    schema = raw.dig(*schema['$ref'].delete_prefix('#/').split('/')) while schema.key?('$ref')
    case value
    when Array
      value.each_with_index.flat_map { |one, index| required_of(schema['items'], one, path + [index]) }
    when Hash
      members = schema.fetch('properties', {})
      here = schema.fetch('required', []).map { |name| [path, name, null?(members.fetch(name))] }
      here + members.flat_map { |name, member| value.key?(name) ? required_of(member, value[name], path + [name]) : [] }
    else []
    end
  end

  def null?(schema)
    Array(schema['type']).include?('null') || schema.fetch('anyOf', []).any? { |one| one['type'] == 'null' }
  end

  # A copy of the example, which reads each path to a member.
  def copy(example)
    JSON.parse(JSON.generate(example)).extend(Reaching)
  end

  module Reaching
    def dig_or_self(path)
      path.empty? ? self : dig(*path)
    end
  end

  # A time is read as a Time: each is held to the example's at its place, and the example's own text
  # takes its place. Each member is read by its name as text.
  def as_read(written, example)
    case written
    when Hash then written.to_h { |name, member| [name.to_s, as_read(member, example && example[name.to_s])] }
    when Array then written.each_with_index.map { |one, index| as_read(one, example && example[index]) }
    when Time
      assert_equal Time.parse(example).to_i, written.to_i
      example
    else written
    end
  end
end
