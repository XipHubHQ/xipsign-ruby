# frozen_string_literal: true

# The API's answers the specs are given, each as the document gives it, which contract_test.rb
# holds them to.
module Answers
  # An id as the API makes one.
  ID = '01JF8Q4ZK3M7T2V9W5X1YH0RAB'

  AT = '2026-12-10T14:02:11.000Z'

  # An address an answer may carry, whose signature is what an error or a printout must not show.
  ELSEWHERE = 'https://storage.example.com/a?signature=example'

  module_function

  def envelope(changed = {})
    {
      'id' => ID,
      'title' => 'Closing agreement, 12 Alder Court',
      'status' => 'sent',
      'seal_failure' => nil,
      'sealed_copy' => nil,
      'routing' => 'in_order',
      'created_at' => AT,
      'expires_at' => AT,
      'documents' => [{ 'id' => ID, 'name' => 'Closing agreement.pdf', 'content_type' => 'application/pdf',
                        'size_bytes' => 1, 'sha256' => '0' * 64 }],
      'recipients' => [{ 'id' => ID, 'order' => 1, 'name' => 'Jordan Reyes', 'email' => 'jordan.reyes@example.com',
                         'role' => 'signer', 'host_email' => nil, 'status' => 'pending', 'signed_at' => nil,
                         'approved_at' => nil, 'declined_at' => nil, 'decline_reason' => nil,
                         'handed_off_at' => nil, 'handed_off_to' => nil }]
    }.merge(changed)
  end

  def refusal(code)
    { 'error' => { 'code' => code, 'message' => 'The API key is not valid.', 'request_id' => ID } }
  end
end
