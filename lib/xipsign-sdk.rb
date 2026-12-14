=begin
XipSign API

API version: 2026-09-26

=end

# Common files
require 'xipsign-sdk/api_client'
require 'xipsign-sdk/api_error'
require 'xipsign-sdk/api_model_base'
require 'xipsign-sdk/version'
require 'xipsign-sdk/configuration'
require 'xipsign-sdk/config'
require 'xipsign-sdk/api_version'

# Models
require 'xipsign-sdk/models/convert_document'
require 'xipsign-sdk/models/converted_document'
require 'xipsign-sdk/models/create_draft'
require 'xipsign-sdk/models/create_draft_documents_inner'
require 'xipsign-sdk/models/create_envelope'
require 'xipsign-sdk/models/create_envelope_documents_inner'
require 'xipsign-sdk/models/create_envelope_fields_inner'
require 'xipsign-sdk/models/create_envelope_from_template'
require 'xipsign-sdk/models/create_envelope_from_template_recipients_inner'
require 'xipsign-sdk/models/create_envelope_recipients_inner'
require 'xipsign-sdk/models/create_signing_session'
require 'xipsign-sdk/models/draft_created'
require 'xipsign-sdk/models/envelope'
require 'xipsign-sdk/models/envelope_created'
require 'xipsign-sdk/models/envelope_created_documents_inner'
require 'xipsign-sdk/models/envelope_created_recipients_inner'
require 'xipsign-sdk/models/envelope_documents_inner'
require 'xipsign-sdk/models/envelope_page'
require 'xipsign-sdk/models/envelope_page_data_inner'
require 'xipsign-sdk/models/envelope_recipients_inner'
require 'xipsign-sdk/models/envelope_seal_failure'
require 'xipsign-sdk/models/envelope_sealed_copy'
require 'xipsign-sdk/models/envelope_voided'
require 'xipsign-sdk/models/error_body'
require 'xipsign-sdk/models/error_body_error'
require 'xipsign-sdk/models/sealed_copy_download'
require 'xipsign-sdk/models/search_envelopes'
require 'xipsign-sdk/models/signing_session'
require 'xipsign-sdk/models/webhook_event'

# APIs
require 'xipsign-sdk/api/xip_sign_api'

# The SDK's own files
require 'xipsign-sdk/reads_answers'
require 'xipsign-sdk/client'
require 'xipsign-sdk/unprinted'
require 'xipsign-sdk/webhook'
