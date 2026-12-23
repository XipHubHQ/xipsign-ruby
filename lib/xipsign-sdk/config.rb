# frozen_string_literal: true

# The SDK's defaults, each set here once, which the code and its specs read.

module XipSignSdk
  # The seconds each wait of a call may take, unless the client's block sets another timeout.
  TIMEOUT_SECONDS = 120

  # How far a webhook's webhook-timestamp may be from now, either way, in seconds, for
  # verify_webhook to take it, unless the call gives its own tolerance_seconds: Standard Webhooks'
  # five minutes.
  WEBHOOK_TOLERANCE_SECONDS = 300

  # Where an API key is made.
  API_KEYS_URL = 'https://developer.xipsign.com/console/keys'
end
