# frozen_string_literal: true

# The README's two samples, run as they are written: the first sends the document it reads to one
# signer, in a request the API's document takes, and the second reads a webhook's event.

require 'test_helper'
require 'minitest/mock'
require 'tmpdir'

class ReadmeTest < Minitest::Test
  SAMPLES = File.read(File.expand_path('../README.md', __dir__), encoding: 'UTF-8')
                .scan(/^```ruby\n(.*?)^```$/m).flatten

  # The stand-in's adapter as Faraday's default, for the client a sample makes itself.
  class Everywhere < StandIn::Adapter
    class << self
      attr_accessor :stand_in
    end

    def initialize(app)
      super(app, self.class.stand_in)
    end
  end

  def test_the_readme_has_its_two_samples
    assert_equal 2, SAMPLES.size
  end

  def test_the_first_sample_sends_a_document_as_the_api_asks
    document = Contract.load
    operation = document.offered.find { |one| one[:id] == 'createEnvelope' }
    stand_in = StandIn.answering(operation[:success], operation[:example])
    usual = Faraday.default_adapter
    ENV['XIPSIGN_KEY'] = StandIn::KEY
    Everywhere.stand_in = stand_in
    Faraday.default_adapter = Everywhere

    envelope = Dir.mktmpdir do |dir|
      File.binwrite(File.join(dir, 'Closing agreement.pdf'), "%PDF-1.7\n")
      Dir.chdir(dir) { Object.new.instance_eval("#{SAMPLES[0]}\nenvelope", 'README.md') }
    end

    assert_instance_of XipSignSdk::EnvelopeCreated, envelope
    assert_equal 1, stand_in.requests.size
    assert_equal ['createEnvelope', []], document.read_request(stand_in.requests.first, XipSignSdk::API_VERSION)
  ensure
    ENV.delete('XIPSIGN_KEY')
    Faraday.default_adapter = usual if usual
  end

  def test_the_second_sample_reads_a_webhooks_event
    one = JSON.parse(File.read(File.expand_path('../testdata/webhooks.json', __dir__), encoding: 'UTF-8'))['cases']
              .find { |held| held.key?('event') }
    ENV['XIPSIGN_WEBHOOK_SECRET'] = one['secrets'].first
    request = Struct.new(:raw_post, :headers).new(one['body'], one['headers'])
    reader = Object.new
    reader.define_singleton_method(:request) { request }

    event = Time.stub(:now, Time.at(one['now'])) { reader.instance_eval("#{SAMPLES[1]}\nevent", 'README.md') }

    assert_equal one['event']['id'], event.id
  ensure
    ENV.delete('XIPSIGN_WEBHOOK_SECRET')
  end
end
