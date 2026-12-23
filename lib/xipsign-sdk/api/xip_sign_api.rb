=begin
XipSign API

API version: 2026-09-26

=end

require 'cgi'

module XipSignSdk
  class XipSignApi
    attr_accessor :api_client

    def initialize(api_client = ApiClient.default)
      @api_client = api_client
    end

    # Convert a document to a PDF
    # Turns a file into a PDF and answers it as an envelope's document, to send as documents[0] of the create request. The name's extension says the format, one of .doc .docx .docm .dot .dotx .dotm .rtf .txt .htm .html .wpd .xls .xlsx .xlsm .csv .ppt .pptx .pptm .pps .ppsx .pot .potx .jpg .jpeg .png .gif .bmp .tif .tiff, and the bytes must be of that kind. The file and the PDF are each at most 25 MiB, which the request and the answer hold as base64. The answer's name is the file's with .pdf in place of its extension. A request sent again converts again. The envelope's document is XipSign's copy of this PDF: place the fields by position on its pages.
    # @param convert_document [ConvertDocument]
    # @return [ConvertedDocument]
    def convert_document(convert_document, opts = {})
      data, _status_code, _headers = convert_document_with_http_info(convert_document, opts)
      data
    end

    # Convert a document to a PDF
    # Turns a file into a PDF and answers it as an envelope's document, to send as documents[0] of the create request. The name's extension says the format, one of .doc .docx .docm .dot .dotx .dotm .rtf .txt .htm .html .wpd .xls .xlsx .xlsm .csv .ppt .pptx .pptm .pps .ppsx .pot .potx .jpg .jpeg .png .gif .bmp .tif .tiff, and the bytes must be of that kind. The file and the PDF are each at most 25 MiB, which the request and the answer hold as base64. The answer's name is the file's with .pdf in place of its extension. A request sent again converts again. The envelope's document is XipSign's copy of this PDF: place the fields by position on its pages.
    # @param convert_document [ConvertDocument]
    # @return [Array<(ConvertedDocument, Integer, Hash)>] ConvertedDocument data, response status code and response headers
    def convert_document_with_http_info(convert_document, opts = {})
      local_var_path = '/document-conversions'

      # query parameters
      query_params = opts[:query_params] || {}

      # header parameters
      header_params = opts[:header_params] || {}
      header_params['Accept'] = @api_client.select_header_accept(['application/json']) unless header_params['Accept']
      content_type = @api_client.select_header_content_type(['application/json'])
      header_params['Content-Type'] = content_type unless content_type.nil?

      post_body = @api_client.object_to_http_body(convert_document)

      new_options = opts.merge(
        :header_params => header_params,
        :query_params => query_params,
        :body => post_body,
        :return_type => 'ConvertedDocument'
      )

      @api_client.call_api(:POST, local_var_path, new_options)
    end

    # Create a draft
    # Reads each document from its url once and keeps it: an https link on a public host, answering 200 with a PDF of at most 25 MiB whose SHA-256 is sha256. XipSign keeps its own copy of the document, which the signer is shown and which is sealed: the envelope's documents give that copy's size_bytes and sha256. A document is at most 2000 pages. One XipSign does not take answers invalid_request, whose details give its place as document and a reason: unreadable, signed, too_many_pages. Send the person to prepare_url, which opens the draft in the web app for sender_email, signed in and a member of the key's org: the first time before expires_at, and for that person alone after. The envelope they send has the draft's id and the key's mode, so getEnvelope and getSealedCopy read it and the org's webhooks of that mode are told of it. An org's drafts are limited: past the limit the answer is rate_limit_exceeded, with Retry-After. A request sent again within 24 hours with the same Idempotency-Key and body is answered with the first response and its X-Request-Id, prepare_url null.
    # @param idempotency_key [String] A key you make for this request, at most 255 characters.
    # @param create_draft [CreateDraft]
    # @return [DraftCreated]
    def create_draft(idempotency_key, create_draft, opts = {})
      data, _status_code, _headers = create_draft_with_http_info(idempotency_key, create_draft, opts)
      data
    end

    # Create a draft
    # Reads each document from its url once and keeps it: an https link on a public host, answering 200 with a PDF of at most 25 MiB whose SHA-256 is sha256. XipSign keeps its own copy of the document, which the signer is shown and which is sealed: the envelope's documents give that copy's size_bytes and sha256. A document is at most 2000 pages. One XipSign does not take answers invalid_request, whose details give its place as document and a reason: unreadable, signed, too_many_pages. Send the person to prepare_url, which opens the draft in the web app for sender_email, signed in and a member of the key's org: the first time before expires_at, and for that person alone after. The envelope they send has the draft's id and the key's mode, so getEnvelope and getSealedCopy read it and the org's webhooks of that mode are told of it. An org's drafts are limited: past the limit the answer is rate_limit_exceeded, with Retry-After. A request sent again within 24 hours with the same Idempotency-Key and body is answered with the first response and its X-Request-Id, prepare_url null.
    # @param idempotency_key [String] A key you make for this request, at most 255 characters.
    # @param create_draft [CreateDraft]
    # @return [Array<(DraftCreated, Integer, Hash)>] DraftCreated data, response status code and response headers
    def create_draft_with_http_info(idempotency_key, create_draft, opts = {})
      local_var_path = '/drafts'

      # query parameters
      query_params = opts[:query_params] || {}

      # header parameters
      header_params = opts[:header_params] || {}
      header_params['Accept'] = @api_client.select_header_accept(['application/json']) unless header_params['Accept']
      content_type = @api_client.select_header_content_type(['application/json'])
      header_params['Content-Type'] = content_type unless content_type.nil?
      header_params[:'Idempotency-Key'] = idempotency_key

      post_body = @api_client.object_to_http_body(create_draft)

      new_options = opts.merge(
        :header_params => header_params,
        :query_params => query_params,
        :body => post_body,
        :return_type => 'DraftCreated'
      )

      @api_client.call_api(:POST, local_var_path, new_options)
    end

    # Create an envelope
    # The document is at most 25 MiB, which the request holds as base64. XipSign keeps its own copy of the document, which the signer is shown and which is sealed: the envelope's documents give that copy's size_bytes and sha256. A document is at most 2000 pages. One XipSign does not take answers invalid_request, whose details give its place as document and a reason: unreadable, signed, too_many_pages. A field with shown_when shows only while the checkbox it names, by its place in fields from 1, is checked where checked is true, or is not checked where checked is false: the checkbox is another field of the same recipient and has no shown_when of its own. A field that is not showing needs no value and is not in the sealed copy. A value given to a field that the sender's own checkbox keeps from ever showing answers invalid_request. A field of kind attachment asks its signer for one file, a PDF, JPG or PNG of at most 100 pages, in the words of its label where it has one, and an envelope holds at most 5 of them. The pages of each attached file follow the documents' in the sealed copy, before its certificate of completion. An org's envelopes are limited, and so are those to one address, counted for each recipient whose mail reaches it, the recipient's own and the host's of a signer in person: past a limit the answer is rate_limit_exceeded, with Retry-After. A request sent again within 24 hours with the same Idempotency-Key and body is answered with the first response and its X-Request-Id.
    # @param idempotency_key [String] A key you make for this request, at most 255 characters.
    # @param create_envelope [CreateEnvelope]
    # @return [EnvelopeCreated]
    def create_envelope(idempotency_key, create_envelope, opts = {})
      data, _status_code, _headers = create_envelope_with_http_info(idempotency_key, create_envelope, opts)
      data
    end

    # Create an envelope
    # The document is at most 25 MiB, which the request holds as base64. XipSign keeps its own copy of the document, which the signer is shown and which is sealed: the envelope's documents give that copy's size_bytes and sha256. A document is at most 2000 pages. One XipSign does not take answers invalid_request, whose details give its place as document and a reason: unreadable, signed, too_many_pages. A field with shown_when shows only while the checkbox it names, by its place in fields from 1, is checked where checked is true, or is not checked where checked is false: the checkbox is another field of the same recipient and has no shown_when of its own. A field that is not showing needs no value and is not in the sealed copy. A value given to a field that the sender's own checkbox keeps from ever showing answers invalid_request. A field of kind attachment asks its signer for one file, a PDF, JPG or PNG of at most 100 pages, in the words of its label where it has one, and an envelope holds at most 5 of them. The pages of each attached file follow the documents' in the sealed copy, before its certificate of completion. An org's envelopes are limited, and so are those to one address, counted for each recipient whose mail reaches it, the recipient's own and the host's of a signer in person: past a limit the answer is rate_limit_exceeded, with Retry-After. A request sent again within 24 hours with the same Idempotency-Key and body is answered with the first response and its X-Request-Id.
    # @param idempotency_key [String] A key you make for this request, at most 255 characters.
    # @param create_envelope [CreateEnvelope]
    # @return [Array<(EnvelopeCreated, Integer, Hash)>] EnvelopeCreated data, response status code and response headers
    def create_envelope_with_http_info(idempotency_key, create_envelope, opts = {})
      local_var_path = '/envelopes'

      # query parameters
      query_params = opts[:query_params] || {}

      # header parameters
      header_params = opts[:header_params] || {}
      header_params['Accept'] = @api_client.select_header_accept(['application/json']) unless header_params['Accept']
      content_type = @api_client.select_header_content_type(['application/json'])
      header_params['Content-Type'] = content_type unless content_type.nil?
      header_params[:'Idempotency-Key'] = idempotency_key

      post_body = @api_client.object_to_http_body(create_envelope)

      new_options = opts.merge(
        :header_params => header_params,
        :query_params => query_params,
        :body => post_body,
        :return_type => 'EnvelopeCreated'
      )

      @api_client.call_api(:POST, local_var_path, new_options)
    end

    # Create an envelope from a template
    # Creates an envelope from a template of the key's org, with the template's document, fields and signing order. recipients holds one person for each of the template's roles, in the template's order, and each signs, approves or gets a copy as the role in their place does. A role that signs in person takes its host's address in host_email, and no other role takes one. Any other template answers not_found. An org's envelopes are limited, and so are those to one recipient's address: past a limit the answer is rate_limit_exceeded, with Retry-After. A request sent again within 24 hours with the same Idempotency-Key and body is answered with the first response and its X-Request-Id.
    # @param id [String]
    # @param idempotency_key [String] A key you make for this request, at most 255 characters.
    # @param create_envelope_from_template [CreateEnvelopeFromTemplate]
    # @return [EnvelopeCreated]
    def create_envelope_from_template(id, idempotency_key, create_envelope_from_template, opts = {})
      data, _status_code, _headers = create_envelope_from_template_with_http_info(id, idempotency_key, create_envelope_from_template, opts)
      data
    end

    # Create an envelope from a template
    # Creates an envelope from a template of the key's org, with the template's document, fields and signing order. recipients holds one person for each of the template's roles, in the template's order, and each signs, approves or gets a copy as the role in their place does. A role that signs in person takes its host's address in host_email, and no other role takes one. Any other template answers not_found. An org's envelopes are limited, and so are those to one recipient's address: past a limit the answer is rate_limit_exceeded, with Retry-After. A request sent again within 24 hours with the same Idempotency-Key and body is answered with the first response and its X-Request-Id.
    # @param id [String]
    # @param idempotency_key [String] A key you make for this request, at most 255 characters.
    # @param create_envelope_from_template [CreateEnvelopeFromTemplate]
    # @return [Array<(EnvelopeCreated, Integer, Hash)>] EnvelopeCreated data, response status code and response headers
    def create_envelope_from_template_with_http_info(id, idempotency_key, create_envelope_from_template, opts = {})
      # An empty part, "." or ".." would send this call to another route.
      id_part = CGI.escape(id.to_s)
      fail ArgumentError, 'create_envelope_from_template needs an id.' if ['', '.', '..'].include?(id_part)

      local_var_path = '/templates/{id}/envelopes'.sub('{' + 'id' + '}', id_part)

      # query parameters
      query_params = opts[:query_params] || {}

      # header parameters
      header_params = opts[:header_params] || {}
      header_params['Accept'] = @api_client.select_header_accept(['application/json']) unless header_params['Accept']
      content_type = @api_client.select_header_content_type(['application/json'])
      header_params['Content-Type'] = content_type unless content_type.nil?
      header_params[:'Idempotency-Key'] = idempotency_key

      post_body = @api_client.object_to_http_body(create_envelope_from_template)

      new_options = opts.merge(
        :header_params => header_params,
        :query_params => query_params,
        :body => post_body,
        :return_type => 'EnvelopeCreated'
      )

      @api_client.call_api(:POST, local_var_path, new_options)
    end

    # Create a signing session
    # Makes a session for a signer whose turn has come, in an envelope that is open, and answers with the embed_url to frame at origin: it opens once, until expires_at. A signer who signs in person, whose recipient names a host_email, has no signing session: the host's link opens their page, and the request answers invalid_request. At most 50 sessions are made for a signer in an envelope; past that, 409 conflict. A request sent again within 24 hours with the same Idempotency-Key and body is answered with the first response and its X-Request-Id, embed_url null. At each end it shows, the frame posts {\"type\":\"xipsign.signing.ended\",\"session_id\",\"envelope_id\",\"outcome\"} to window.parent, targeted at origin, with outcome one of signed, approved, declined, handed_off, expired, closed, not_your_turn, code_locked, gone, envelope_id null on gone. Check the message's origin and its source frame, and take the signed webhook as the outcome: the message carries no proof.
    # @param id [String]
    # @param idempotency_key [String] A key you make for this request, at most 255 characters.
    # @param create_signing_session [CreateSigningSession]
    # @return [SigningSession]
    def create_signing_session(id, idempotency_key, create_signing_session, opts = {})
      data, _status_code, _headers = create_signing_session_with_http_info(id, idempotency_key, create_signing_session, opts)
      data
    end

    # Create a signing session
    # Makes a session for a signer whose turn has come, in an envelope that is open, and answers with the embed_url to frame at origin: it opens once, until expires_at. A signer who signs in person, whose recipient names a host_email, has no signing session: the host's link opens their page, and the request answers invalid_request. At most 50 sessions are made for a signer in an envelope; past that, 409 conflict. A request sent again within 24 hours with the same Idempotency-Key and body is answered with the first response and its X-Request-Id, embed_url null. At each end it shows, the frame posts {\"type\":\"xipsign.signing.ended\",\"session_id\",\"envelope_id\",\"outcome\"} to window.parent, targeted at origin, with outcome one of signed, approved, declined, handed_off, expired, closed, not_your_turn, code_locked, gone, envelope_id null on gone. Check the message's origin and its source frame, and take the signed webhook as the outcome: the message carries no proof.
    # @param id [String]
    # @param idempotency_key [String] A key you make for this request, at most 255 characters.
    # @param create_signing_session [CreateSigningSession]
    # @return [Array<(SigningSession, Integer, Hash)>] SigningSession data, response status code and response headers
    def create_signing_session_with_http_info(id, idempotency_key, create_signing_session, opts = {})
      # An empty part, "." or ".." would send this call to another route.
      id_part = CGI.escape(id.to_s)
      fail ArgumentError, 'create_signing_session needs an id.' if ['', '.', '..'].include?(id_part)

      local_var_path = '/envelopes/{id}/signing-sessions'.sub('{' + 'id' + '}', id_part)

      # query parameters
      query_params = opts[:query_params] || {}

      # header parameters
      header_params = opts[:header_params] || {}
      header_params['Accept'] = @api_client.select_header_accept(['application/json']) unless header_params['Accept']
      content_type = @api_client.select_header_content_type(['application/json'])
      header_params['Content-Type'] = content_type unless content_type.nil?
      header_params[:'Idempotency-Key'] = idempotency_key

      post_body = @api_client.object_to_http_body(create_signing_session)

      new_options = opts.merge(
        :header_params => header_params,
        :query_params => query_params,
        :body => post_body,
        :return_type => 'SigningSession'
      )

      @api_client.call_api(:POST, local_var_path, new_options)
    end

    # Add a webhook
    # Takes the access token of an app a person connected, never an API key. The webhook is sent the events it names, of the live envelopes of the organization the app was connected in. A person's app holds at most 50 webhooks; past that, 409 conflict. A webhook is removed when the app is disconnected or the person leaves the organization, and when its address answers 410. A request sent again within 24 hours with the same Idempotency-Key and body is answered with the first response and its X-Request-Id, secret null.
    # @param idempotency_key [String] A key you make for this request, at most 255 characters.
    # @param create_webhook [CreateWebhook]
    # @return [WebhookCreated]
    def create_webhook(idempotency_key, create_webhook, opts = {})
      data, _status_code, _headers = create_webhook_with_http_info(idempotency_key, create_webhook, opts)
      data
    end

    # Add a webhook
    # Takes the access token of an app a person connected, never an API key. The webhook is sent the events it names, of the live envelopes of the organization the app was connected in. A person's app holds at most 50 webhooks; past that, 409 conflict. A webhook is removed when the app is disconnected or the person leaves the organization, and when its address answers 410. A request sent again within 24 hours with the same Idempotency-Key and body is answered with the first response and its X-Request-Id, secret null.
    # @param idempotency_key [String] A key you make for this request, at most 255 characters.
    # @param create_webhook [CreateWebhook]
    # @return [Array<(WebhookCreated, Integer, Hash)>] WebhookCreated data, response status code and response headers
    def create_webhook_with_http_info(idempotency_key, create_webhook, opts = {})
      local_var_path = '/webhooks'

      # query parameters
      query_params = opts[:query_params] || {}

      # header parameters
      header_params = opts[:header_params] || {}
      header_params['Accept'] = @api_client.select_header_accept(['application/json']) unless header_params['Accept']
      content_type = @api_client.select_header_content_type(['application/json'])
      header_params['Content-Type'] = content_type unless content_type.nil?
      header_params[:'Idempotency-Key'] = idempotency_key

      post_body = @api_client.object_to_http_body(create_webhook)

      new_options = opts.merge(
        :header_params => header_params,
        :query_params => query_params,
        :body => post_body,
        :return_type => 'WebhookCreated'
      )

      @api_client.call_api(:POST, local_var_path, new_options)
    end

    # Remove a webhook
    # Takes the access token of the app that added the webhook.
    # @param id [String]
    # @return [nil]
    def delete_webhook(id, opts = {})
      delete_webhook_with_http_info(id, opts)
      nil
    end

    # Remove a webhook
    # Takes the access token of the app that added the webhook.
    # @param id [String]
    # @return [Array<(nil, Integer, Hash)>] nil, response status code and response headers
    def delete_webhook_with_http_info(id, opts = {})
      # An empty part, "." or ".." would send this call to another route.
      id_part = CGI.escape(id.to_s)
      fail ArgumentError, 'delete_webhook needs an id.' if ['', '.', '..'].include?(id_part)

      local_var_path = '/webhooks/{id}'.sub('{' + 'id' + '}', id_part)

      # query parameters
      query_params = opts[:query_params] || {}

      # header parameters
      header_params = opts[:header_params] || {}
      header_params['Accept'] = @api_client.select_header_accept(['application/json']) unless header_params['Accept']

      post_body = nil

      new_options = opts.merge(
        :header_params => header_params,
        :query_params => query_params,
        :body => post_body,
        :return_type => nil
      )

      @api_client.call_api(:DELETE, local_var_path, new_options)
    end

    # Retrieve the connection
    # Takes the access token of an app a person connected, never an API key.
    # @return [Connection]
    def get_connection(opts = {})
      data, _status_code, _headers = get_connection_with_http_info(opts)
      data
    end

    # Retrieve the connection
    # Takes the access token of an app a person connected, never an API key.
    # @return [Array<(Connection, Integer, Hash)>] Connection data, response status code and response headers
    def get_connection_with_http_info(opts = {})
      local_var_path = '/connection'

      # query parameters
      query_params = opts[:query_params] || {}

      # header parameters
      header_params = opts[:header_params] || {}
      header_params['Accept'] = @api_client.select_header_accept(['application/json']) unless header_params['Accept']

      post_body = nil

      new_options = opts.merge(
        :header_params => header_params,
        :query_params => query_params,
        :body => post_body,
        :return_type => 'Connection'
      )

      @api_client.call_api(:GET, local_var_path, new_options)
    end

    # Retrieve an envelope
    # Reads an envelope of the key's org and environment. Any other envelope answers not_found. An envelope every signer has signed and every approver has approved is signed until its seal is made, and completed after; with a signer or an approver still to act it is sent. A recipient's status can end handed_off, where a signer or an approver passed their turn to another person: handed_off_to names that person, who is a recipient of their own with the same order, so two recipients can share one order, and an envelope can hold more recipients than the request that made it named. While it is signed, seal_failure holds the code and the time of the last try that did not finish, and is null before one fails and once it is completed; XipSign tries again. The codes: credential_unconfigured, no signing key is set for the environment of the envelope; signer_unavailable, the signing key did not answer; signer_certificate_invalid, the signing certificate cannot be used; timestamp_missing, no timestamp was given; timestamp_invalid, a timestamp given did not verify; signature_invalid, the signature did not verify; signature_too_large, the signature did not fit in the file; document_altered, the sealed file did not begin with the file sealed; document_unreadable, the document is not a readable PDF; document_missing, the stored document is missing or is not the one recorded; storage_unavailable, the document store did not answer; ledger_unverified, the envelope's record did not verify; fields_mismatch, a field's value is not the one the record holds; final_document_invalid, the final document cannot be drawn. Once it is completed, sealed_copy holds the size, the SHA-256 and the time of its sealed copy, and is null before.
    # @param id [String]
    # @return [Envelope]
    def get_envelope(id, opts = {})
      data, _status_code, _headers = get_envelope_with_http_info(id, opts)
      data
    end

    # Retrieve an envelope
    # Reads an envelope of the key's org and environment. Any other envelope answers not_found. An envelope every signer has signed and every approver has approved is signed until its seal is made, and completed after; with a signer or an approver still to act it is sent. A recipient's status can end handed_off, where a signer or an approver passed their turn to another person: handed_off_to names that person, who is a recipient of their own with the same order, so two recipients can share one order, and an envelope can hold more recipients than the request that made it named. While it is signed, seal_failure holds the code and the time of the last try that did not finish, and is null before one fails and once it is completed; XipSign tries again. The codes: credential_unconfigured, no signing key is set for the environment of the envelope; signer_unavailable, the signing key did not answer; signer_certificate_invalid, the signing certificate cannot be used; timestamp_missing, no timestamp was given; timestamp_invalid, a timestamp given did not verify; signature_invalid, the signature did not verify; signature_too_large, the signature did not fit in the file; document_altered, the sealed file did not begin with the file sealed; document_unreadable, the document is not a readable PDF; document_missing, the stored document is missing or is not the one recorded; storage_unavailable, the document store did not answer; ledger_unverified, the envelope's record did not verify; fields_mismatch, a field's value is not the one the record holds; final_document_invalid, the final document cannot be drawn. Once it is completed, sealed_copy holds the size, the SHA-256 and the time of its sealed copy, and is null before.
    # @param id [String]
    # @return [Array<(Envelope, Integer, Hash)>] Envelope data, response status code and response headers
    def get_envelope_with_http_info(id, opts = {})
      # An empty part, "." or ".." would send this call to another route.
      id_part = CGI.escape(id.to_s)
      fail ArgumentError, 'get_envelope needs an id.' if ['', '.', '..'].include?(id_part)

      local_var_path = '/envelopes/{id}'.sub('{' + 'id' + '}', id_part)

      # query parameters
      query_params = opts[:query_params] || {}

      # header parameters
      header_params = opts[:header_params] || {}
      header_params['Accept'] = @api_client.select_header_accept(['application/json']) unless header_params['Accept']

      post_body = nil

      new_options = opts.merge(
        :header_params => header_params,
        :query_params => query_params,
        :body => post_body,
        :return_type => 'Envelope'
      )

      @api_client.call_api(:GET, local_var_path, new_options)
    end

    # Retrieve an envelope's sealed copy
    # Answers a link to download the sealed copy of a completed envelope of the key's org and environment, with its size_bytes and sha256, which the downloaded file is checked against. The file is one PDF: the signed document, then the pages of any file a signer attached, then its certificate of completion as its last pages. The link is good until expires_at and stops at once if the key is revoked. An envelope that is not completed answers conflict, and any other answers not_found.
    # @param id [String]
    # @return [SealedCopyDownload]
    def get_sealed_copy(id, opts = {})
      data, _status_code, _headers = get_sealed_copy_with_http_info(id, opts)
      data
    end

    # Retrieve an envelope's sealed copy
    # Answers a link to download the sealed copy of a completed envelope of the key's org and environment, with its size_bytes and sha256, which the downloaded file is checked against. The file is one PDF: the signed document, then the pages of any file a signer attached, then its certificate of completion as its last pages. The link is good until expires_at and stops at once if the key is revoked. An envelope that is not completed answers conflict, and any other answers not_found.
    # @param id [String]
    # @return [Array<(SealedCopyDownload, Integer, Hash)>] SealedCopyDownload data, response status code and response headers
    def get_sealed_copy_with_http_info(id, opts = {})
      # An empty part, "." or ".." would send this call to another route.
      id_part = CGI.escape(id.to_s)
      fail ArgumentError, 'get_sealed_copy needs an id.' if ['', '.', '..'].include?(id_part)

      local_var_path = '/envelopes/{id}/sealed-copy'.sub('{' + 'id' + '}', id_part)

      # query parameters
      query_params = opts[:query_params] || {}

      # header parameters
      header_params = opts[:header_params] || {}
      header_params['Accept'] = @api_client.select_header_accept(['application/json']) unless header_params['Accept']

      post_body = nil

      new_options = opts.merge(
        :header_params => header_params,
        :query_params => query_params,
        :body => post_body,
        :return_type => 'SealedCopyDownload'
      )

      @api_client.call_api(:GET, local_var_path, new_options)
    end

    # Retrieve an envelope waiting on the person
    # Takes the access token of an app a person connected, never an API key, and answers only while the app holds a signing limit the person approved: without one, 403 signing_limit_required. The envelopes are those sent to the address the person proved when they approved the limit, from any sender, that are open and wait on the person's signature now. An envelope whose org asks for an emailed code is not among them. Reads one with its documents and the fields the person fills; any other envelope answers not_found. Its filled member holds what the sender and the signers who have signed already filled in on the documents, a signature or initials given as the signer's name and a hash, and an attached file by its name alone. The linked files do not show these, so show them to the person before they sign; the envelope's ledger records them as shown through the app. A field the sender tied to a checkbox of the person's with shown_when, whose field_id is the checkbox's field ID, shows only while that checkbox is checked where checked is true, or is not checked where checked is false: a field that does not show takes no entry. Each document has a link on the files host, and reading its bytes through the link is recorded in the envelope's ledger as a view made through the app, naming the app and the limit.
    # @param id [String]
    # @return [SigningRequest]
    def get_signing_request(id, opts = {})
      data, _status_code, _headers = get_signing_request_with_http_info(id, opts)
      data
    end

    # Retrieve an envelope waiting on the person
    # Takes the access token of an app a person connected, never an API key, and answers only while the app holds a signing limit the person approved: without one, 403 signing_limit_required. The envelopes are those sent to the address the person proved when they approved the limit, from any sender, that are open and wait on the person's signature now. An envelope whose org asks for an emailed code is not among them. Reads one with its documents and the fields the person fills; any other envelope answers not_found. Its filled member holds what the sender and the signers who have signed already filled in on the documents, a signature or initials given as the signer's name and a hash, and an attached file by its name alone. The linked files do not show these, so show them to the person before they sign; the envelope's ledger records them as shown through the app. A field the sender tied to a checkbox of the person's with shown_when, whose field_id is the checkbox's field ID, shows only while that checkbox is checked where checked is true, or is not checked where checked is false: a field that does not show takes no entry. Each document has a link on the files host, and reading its bytes through the link is recorded in the envelope's ledger as a view made through the app, naming the app and the limit.
    # @param id [String]
    # @return [Array<(SigningRequest, Integer, Hash)>] SigningRequest data, response status code and response headers
    def get_signing_request_with_http_info(id, opts = {})
      # An empty part, "." or ".." would send this call to another route.
      id_part = CGI.escape(id.to_s)
      fail ArgumentError, 'get_signing_request needs an id.' if ['', '.', '..'].include?(id_part)

      local_var_path = '/signing-requests/{id}'.sub('{' + 'id' + '}', id_part)

      # query parameters
      query_params = opts[:query_params] || {}

      # header parameters
      header_params = opts[:header_params] || {}
      header_params['Accept'] = @api_client.select_header_accept(['application/json']) unless header_params['Accept']

      post_body = nil

      new_options = opts.merge(
        :header_params => header_params,
        :query_params => query_params,
        :body => post_body,
        :return_type => 'SigningRequest'
      )

      @api_client.call_api(:GET, local_var_path, new_options)
    end

    # List envelopes
    # Lists the envelopes of the key's org and environment. Newest first, 20 a page where limit is not sent. starting_after takes a page's next_cursor and ending_before its previous_cursor, with the same state and search.
    # @option opts [String] :state
    # @option opts [String] :starting_after
    # @option opts [String] :ending_before
    # @option opts [Integer] :limit (default 20)
    # @return [EnvelopePage]
    def list_envelopes(opts = {})
      data, _status_code, _headers = list_envelopes_with_http_info(opts)
      data
    end

    # List envelopes
    # Lists the envelopes of the key's org and environment. Newest first, 20 a page where limit is not sent. starting_after takes a page's next_cursor and ending_before its previous_cursor, with the same state and search.
    # @option opts [String] :state
    # @option opts [String] :starting_after
    # @option opts [String] :ending_before
    # @option opts [Integer] :limit (default 20)
    # @return [Array<(EnvelopePage, Integer, Hash)>] EnvelopePage data, response status code and response headers
    def list_envelopes_with_http_info(opts = {})
      local_var_path = '/envelopes'

      # query parameters
      query_params = opts[:query_params] || {}
      query_params[:'state'] = opts[:'state'] unless opts[:'state'].nil?
      query_params[:'starting_after'] = opts[:'starting_after'] unless opts[:'starting_after'].nil?
      query_params[:'ending_before'] = opts[:'ending_before'] unless opts[:'ending_before'].nil?
      query_params[:'limit'] = opts[:'limit'] unless opts[:'limit'].nil?

      # header parameters
      header_params = opts[:header_params] || {}
      header_params['Accept'] = @api_client.select_header_accept(['application/json']) unless header_params['Accept']

      post_body = nil

      new_options = opts.merge(
        :header_params => header_params,
        :query_params => query_params,
        :body => post_body,
        :return_type => 'EnvelopePage'
      )

      @api_client.call_api(:GET, local_var_path, new_options)
    end

    # List the envelopes waiting on the person
    # Takes the access token of an app a person connected, never an API key, and answers only while the app holds a signing limit the person approved: without one, 403 signing_limit_required. The envelopes are those sent to the address the person proved when they approved the limit, from any sender, that are open and wait on the person's signature now. An envelope whose org asks for an emailed code is not among them.
    # @option opts [String] :starting_after
    # @option opts [String] :ending_before
    # @option opts [Integer] :limit (default 20)
    # @return [SigningRequestPage]
    def list_signing_requests(opts = {})
      data, _status_code, _headers = list_signing_requests_with_http_info(opts)
      data
    end

    # List the envelopes waiting on the person
    # Takes the access token of an app a person connected, never an API key, and answers only while the app holds a signing limit the person approved: without one, 403 signing_limit_required. The envelopes are those sent to the address the person proved when they approved the limit, from any sender, that are open and wait on the person's signature now. An envelope whose org asks for an emailed code is not among them.
    # @option opts [String] :starting_after
    # @option opts [String] :ending_before
    # @option opts [Integer] :limit (default 20)
    # @return [Array<(SigningRequestPage, Integer, Hash)>] SigningRequestPage data, response status code and response headers
    def list_signing_requests_with_http_info(opts = {})
      local_var_path = '/signing-requests'

      # query parameters
      query_params = opts[:query_params] || {}
      query_params[:'starting_after'] = opts[:'starting_after'] unless opts[:'starting_after'].nil?
      query_params[:'ending_before'] = opts[:'ending_before'] unless opts[:'ending_before'].nil?
      query_params[:'limit'] = opts[:'limit'] unless opts[:'limit'].nil?

      # header parameters
      header_params = opts[:header_params] || {}
      header_params['Accept'] = @api_client.select_header_accept(['application/json']) unless header_params['Accept']

      post_body = nil

      new_options = opts.merge(
        :header_params => header_params,
        :query_params => query_params,
        :body => post_body,
        :return_type => 'SigningRequestPage'
      )

      @api_client.call_api(:GET, local_var_path, new_options)
    end

    # Search envelopes
    # Finds the envelopes of the key's org and environment whose title, or a recipient's name or email address, holds q, in any case. Newest first, 20 a page where limit is not sent. starting_after takes a page's next_cursor and ending_before its previous_cursor, with the same state and search.
    # @param search_envelopes [SearchEnvelopes]
    # @return [EnvelopePage]
    def search_envelopes(search_envelopes, opts = {})
      data, _status_code, _headers = search_envelopes_with_http_info(search_envelopes, opts)
      data
    end

    # Search envelopes
    # Finds the envelopes of the key's org and environment whose title, or a recipient's name or email address, holds q, in any case. Newest first, 20 a page where limit is not sent. starting_after takes a page's next_cursor and ending_before its previous_cursor, with the same state and search.
    # @param search_envelopes [SearchEnvelopes]
    # @return [Array<(EnvelopePage, Integer, Hash)>] EnvelopePage data, response status code and response headers
    def search_envelopes_with_http_info(search_envelopes, opts = {})
      local_var_path = '/envelopes/search'

      # query parameters
      query_params = opts[:query_params] || {}

      # header parameters
      header_params = opts[:header_params] || {}
      header_params['Accept'] = @api_client.select_header_accept(['application/json']) unless header_params['Accept']
      content_type = @api_client.select_header_content_type(['application/json'])
      header_params['Content-Type'] = content_type unless content_type.nil?

      post_body = @api_client.object_to_http_body(search_envelopes)

      new_options = opts.merge(
        :header_params => header_params,
        :query_params => query_params,
        :body => post_body,
        :return_type => 'EnvelopePage'
      )

      @api_client.call_api(:POST, local_var_path, new_options)
    end

    # Sign the envelope as the person
    # Takes the access token of an app a person connected, never an API key, and answers only while the app holds a signing limit the person approved: without one, 403 signing_limit_required. The envelopes are those sent to the address the person proved when they approved the limit, from any sender, that are open and wait on the person's signature now. An envelope whose org asks for an emailed code is not among them. Signs the person's turn on one: XipSign types the name the sender gave the recipient as the signature, and as the initials where the envelope has an initials field, so no mark is sent. Exactly one of instruction and reference is required: the text of what the person told the app, or the app's own reference to it, which the record keeps with the app and the limit. An envelope that is not the person's to sign now answers not_found, a name the typed signature cannot draw answers mark_invalid, a field the person must fill and the request leaves empty answers field_value_required, and an entry that does not fit its field answers field_entry_invalid, each recording nothing. A field the sender tied to a checkbox of the person's with shown_when, whose field_id is the checkbox's field ID, shows only while that checkbox is checked where checked is true, or is not checked where checked is false: a field that does not show needs no value, and an entry for one answers field_entry_invalid. A field of kind attachment takes its file on XipSign's page alone, so a turn where one shows is signed there: the request answers field_value_required, recording nothing. A request sent again within 24 hours with the same Idempotency-Key is answered with the first response and its X-Request-Id.
    # @param id [String]
    # @param idempotency_key [String] A key you make for this request, at most 255 characters.
    # @param sign_signing_request [SignSigningRequest]
    # @return [Signed]
    def sign_signing_request(id, idempotency_key, sign_signing_request, opts = {})
      data, _status_code, _headers = sign_signing_request_with_http_info(id, idempotency_key, sign_signing_request, opts)
      data
    end

    # Sign the envelope as the person
    # Takes the access token of an app a person connected, never an API key, and answers only while the app holds a signing limit the person approved: without one, 403 signing_limit_required. The envelopes are those sent to the address the person proved when they approved the limit, from any sender, that are open and wait on the person's signature now. An envelope whose org asks for an emailed code is not among them. Signs the person's turn on one: XipSign types the name the sender gave the recipient as the signature, and as the initials where the envelope has an initials field, so no mark is sent. Exactly one of instruction and reference is required: the text of what the person told the app, or the app's own reference to it, which the record keeps with the app and the limit. An envelope that is not the person's to sign now answers not_found, a name the typed signature cannot draw answers mark_invalid, a field the person must fill and the request leaves empty answers field_value_required, and an entry that does not fit its field answers field_entry_invalid, each recording nothing. A field the sender tied to a checkbox of the person's with shown_when, whose field_id is the checkbox's field ID, shows only while that checkbox is checked where checked is true, or is not checked where checked is false: a field that does not show needs no value, and an entry for one answers field_entry_invalid. A field of kind attachment takes its file on XipSign's page alone, so a turn where one shows is signed there: the request answers field_value_required, recording nothing. A request sent again within 24 hours with the same Idempotency-Key is answered with the first response and its X-Request-Id.
    # @param id [String]
    # @param idempotency_key [String] A key you make for this request, at most 255 characters.
    # @param sign_signing_request [SignSigningRequest]
    # @return [Array<(Signed, Integer, Hash)>] Signed data, response status code and response headers
    def sign_signing_request_with_http_info(id, idempotency_key, sign_signing_request, opts = {})
      # An empty part, "." or ".." would send this call to another route.
      id_part = CGI.escape(id.to_s)
      fail ArgumentError, 'sign_signing_request needs an id.' if ['', '.', '..'].include?(id_part)

      local_var_path = '/signing-requests/{id}/sign'.sub('{' + 'id' + '}', id_part)

      # query parameters
      query_params = opts[:query_params] || {}

      # header parameters
      header_params = opts[:header_params] || {}
      header_params['Accept'] = @api_client.select_header_accept(['application/json']) unless header_params['Accept']
      content_type = @api_client.select_header_content_type(['application/json'])
      header_params['Content-Type'] = content_type unless content_type.nil?
      header_params[:'Idempotency-Key'] = idempotency_key

      post_body = @api_client.object_to_http_body(sign_signing_request)

      new_options = opts.merge(
        :header_params => header_params,
        :query_params => query_params,
        :body => post_body,
        :return_type => 'Signed'
      )

      @api_client.call_api(:POST, local_var_path, new_options)
    end

    # Void an envelope
    # A request sent again within 24 hours with the same Idempotency-Key is answered with the first response and its X-Request-Id.
    # @param id [String]
    # @param idempotency_key [String] A key you make for this request, at most 255 characters.
    # @return [EnvelopeVoided]
    def void_envelope(id, idempotency_key, opts = {})
      data, _status_code, _headers = void_envelope_with_http_info(id, idempotency_key, opts)
      data
    end

    # Void an envelope
    # A request sent again within 24 hours with the same Idempotency-Key is answered with the first response and its X-Request-Id.
    # @param id [String]
    # @param idempotency_key [String] A key you make for this request, at most 255 characters.
    # @return [Array<(EnvelopeVoided, Integer, Hash)>] EnvelopeVoided data, response status code and response headers
    def void_envelope_with_http_info(id, idempotency_key, opts = {})
      # An empty part, "." or ".." would send this call to another route.
      id_part = CGI.escape(id.to_s)
      fail ArgumentError, 'void_envelope needs an id.' if ['', '.', '..'].include?(id_part)

      local_var_path = '/envelopes/{id}/void'.sub('{' + 'id' + '}', id_part)

      # query parameters
      query_params = opts[:query_params] || {}

      # header parameters
      header_params = opts[:header_params] || {}
      header_params['Accept'] = @api_client.select_header_accept(['application/json']) unless header_params['Accept']
      header_params[:'Idempotency-Key'] = idempotency_key

      post_body = nil

      new_options = opts.merge(
        :header_params => header_params,
        :query_params => query_params,
        :body => post_body,
        :return_type => 'EnvelopeVoided'
      )

      @api_client.call_api(:POST, local_var_path, new_options)
    end
  end
end
