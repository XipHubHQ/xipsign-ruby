# frozen_string_literal: true

# The specs run with no credential in their environment.

require 'test_helper'

class CredentialsTest < Minitest::Test
  def test_the_environment_holds_no_credential
    assert_empty Credentials.left(ENV), 'test_helper.rb strips each before any spec loads'
  end

  def test_strip_takes_a_key_a_token_and_xipsigns_variables_and_keeps_the_rest
    environment = {
      'XIPSIGN_KEY' => 'stand-in',
      'XIPSIGN_WEBHOOK_SECRET' => 'stand-in',
      'GITHUB_TOKEN' => 'stand-in',
      'PLAIN_SETTING' => 'kept'
    }

    removed = Credentials.strip(environment)

    assert_equal %w[GITHUB_TOKEN XIPSIGN_KEY XIPSIGN_WEBHOOK_SECRET], removed
    assert_equal({ 'PLAIN_SETTING' => 'kept' }, environment)
  end
end
