#!/usr/bin/env bash
# Prints release= and development= lines for the given -SNAPSHOT project version.
set -eu

current=${1:-}

if [[ "$current" != *-SNAPSHOT ]]; then
  echo "::error::Expected a -SNAPSHOT version in pom.xml, found '$current'" >&2
  exit 1
fi

release=${current%-SNAPSHOT}
if [[ ! "$release" =~ ^(.*\.)([0-9]+)$ ]]; then
  echo "::error::Version '$current' must end in .<number>-SNAPSHOT" >&2
  exit 1
fi

echo "release=$release"
echo "development=${BASH_REMATCH[1]}$(( ${BASH_REMATCH[2]} + 1 ))-SNAPSHOT"
