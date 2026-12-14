# frozen_string_literal: true

# What RubyGems publishes: the gem xipsign-sdk at the version openapi-generator.yaml gives
# XipSignSdk::VERSION, its author, its license and links, the SDK's files, and the gem the client
# requires, at the versions it takes. scripts/build.rb holds its name and its version to the
# settings, and builds it.
require_relative 'lib/xipsign-sdk/version'

Gem::Specification.new do |spec|
  spec.name = 'xipsign-sdk'
  spec.version = XipSignSdk::VERSION
  spec.summary = "XipSign's API for Ruby, generated from its OpenAPI document, and a check that each webhook came from XipSign."
  spec.authors = ['XipSign']
  spec.homepage = 'https://github.com/XipHubHQ/xipsign-ruby'
  spec.license = 'MIT'
  spec.metadata = {
    'source_code_uri' => 'https://github.com/XipHubHQ/xipsign-ruby',
    'bug_tracker_uri' => 'https://xipsign.com/contact'
  }
  spec.required_ruby_version = '>= 3.3'
  spec.files = Dir['lib/**/*.rb'] + %w[LICENSE THIRD-PARTY-NOTICES.md README.md]
  spec.require_paths = ['lib']

  spec.add_dependency 'faraday', '>= 2.0', '< 3.0'
end
