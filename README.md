# xipsign-sdk

XipSign's API for Ruby, generated from its OpenAPI document, and a check that each webhook came
from XipSign.

## Send a document

Make a key in the [developer console](https://developer.xipsign.com/console/keys), then:

```ruby
require 'securerandom'
require 'xipsign-sdk'

xipsign = XipSignSdk::Client.new(ENV.fetch('XIPSIGN_KEY'))
pdf = File.binread('Closing agreement.pdf')

envelope = xipsign.create_envelope(
  SecureRandom.uuid,
  XipSignSdk::CreateEnvelope.new(
    title: 'Closing agreement, 12 Alder Court',
    documents: [
      { name: 'Closing agreement.pdf', content_type: 'application/pdf', content_base64: [pdf].pack('m0') }
    ],
    recipients: [
      { name: 'Jordan Reyes', email: 'jordan.reyes@example.com', role: 'signer' }
    ],
    expires_at: Time.now.utc + (30 * 86_400)
  )
)
```

Each method is an operation of the API, named by its operation id, and answers its data, or raises
a `XipSignSdk::ApiError`.

## Verify a webhook

```ruby
require 'xipsign-sdk'

event = XipSignSdk.verify_webhook(
  request.raw_post,
  request.headers,
  ENV.fetch('XIPSIGN_WEBHOOK_SECRET')
)
```

It answers the event, or raises a `WebhookVerificationError` whose `reason` says why.
