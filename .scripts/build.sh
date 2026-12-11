#!/usr/bin/env bash

set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo >&2 "Build a kustomize directory."
  echo >&2 "Usage: $0 <dir-to-build>"
  echo >&2 "Example: $0 ./dev/karpenter"
  echo >&2 "Example: NAMESPACE=kube-system $0 ./dev/karpenter"
  exit 1
fi

separator=false
for dir in "$@"; do
  kustomize build "$dir" --enable-alpha-plugins --enable-exec --load-restrictor LoadRestrictionsNone --enable-helm |
    namespace="${NAMESPACE:-$(basename "$dir")}" yq 'select(. != null) | .metadata.namespace = (.metadata.namespace // strenv(namespace))' |
    if "$separator"; then sed '1i\
---'; else cat; fi
  separator=true
done
