#!/bin/sh
# Makes the SDK from openapi.json, the API's document: scripts/sdk-document.jq writes the document
# it is generated from, openapi-generator 7.17.0 generates the client from that with
# openapi-generator.yaml and the changed templates in templates/, and this script writes
# api_version.rb from the document's info.version and server. Nothing it writes is edited by hand.
# config.rb, client.rb, reads_answers.rb, unprinted.rb, by_kind.rb, recipient_event.rb and
# webhook.rb are the SDK's own, which it leaves as they are. The generator is openapi-generator-cli
# on the PATH or, where OPENAPI_GENERATOR_JAR names one, that jar run by java. Nothing is fetched.
set -eu
cd "$(dirname "$0")/.."

generator() {
  if [ -n "${OPENAPI_GENERATOR_JAR:-}" ]; then
    java -jar "$OPENAPI_GENERATOR_JAR" "$@"
  else
    openapi-generator-cli "$@"
  fi
}
have=$(generator version)
if [ "$have" != 7.17.0 ]; then
  echo "openapi-generator is $have, and this SDK is generated with 7.17.0." >&2
  exit 1
fi

if ! version=$(jq -er '.info.version | select(test("^[0-9]{4}-[0-9]{2}-[0-9]{2}$"))' openapi.json); then
  echo "openapi.json's info.version is not a day, as 2026-09-26 is." >&2
  exit 1
fi
if ! origin=$(jq -er '.servers
  | select(length == 1 and (.[0] | keys) == ["url"])
  | .[0].url | select(test("^https://[a-z0-9.-]+$"))' openapi.json); then
  echo "openapi.json's servers aren't one https address." >&2
  exit 1
fi

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
jq -f scripts/sdk-document.jq openapi.json > "$work/openapi.json"

# The Ruby files the last run wrote go first, so that one the document no longer makes doesn't stay,
# and api_version.rb, this script's.
if [ -f .openapi-generator/FILES ]; then
  grep -E '^lib/([A-Za-z0-9_-]+/)*[A-Za-z0-9_-]+\.rb$' .openapi-generator/FILES | while IFS= read -r file; do
    rm -f "./$file"
  done
fi
rm -f lib/xipsign-sdk/api_version.rb

generator generate -g ruby -i "$work/openapi.json" -o . -c openapi-generator.yaml -t templates

# The generator writes a comment's quotes, backticks and equals signs as HTML does: each goes back
# as the document wrote it.
cat > "$work/words.sed" <<'SED'
/^[[:space:]]*#/{
s/&#39;/'/g
s/&#x60;/`/g
s/&#x3D;/=/g
s/&quot;/"/g
s/&lt;/</g
s/&gt;/>/g
s/&amp;/\&/g
}
SED
grep -E '^lib/([A-Za-z0-9_-]+/)*[A-Za-z0-9_-]+\.rb$' .openapi-generator/FILES | while IFS= read -r file; do
  sed -E -f "$work/words.sed" "$file" > "$work/cut.rb"
  cat "$work/cut.rb" > "$file"
done
if grep -r -n -E '&(#[0-9]+|#x[0-9a-fA-F]+|amp|lt|gt|quot);' lib; then
  echo "A line above still holds one of HTML's characters: see how to write it back." >&2
  exit 1
fi

# The templates leave out what would put a request or a key in a log, and the generator's own
# checks: a generator that takes a template another way stops here.
if grep -E '^lib/([A-Za-z0-9_-]+/)*[A-Za-z0-9_-]+\.rb$' .openapi-generator/FILES |
  xargs grep -n -E 'debugging|logger|client_side_validation|list_invalid_properties|valid[?]|openapi-generator[.]tech|No description provided|api_key_with_prefix|basic_auth'; then
  echo "A line above is one the templates leave out: see which template the generator now writes it from." >&2
  exit 1
fi

cat > lib/xipsign-sdk/api_version.rb <<VERSION
# frozen_string_literal: true

# Written by scripts/generate.sh from openapi.json's info.version and server. Do not edit.

module XipSignSdk
  # The version of XipSign's API this SDK is generated from, which every request names in its
  # Xip-Version header.
  API_VERSION = '$version'

  # Where the API answers.
  ORIGIN = '$origin'
end
VERSION
