#!/usr/bin/env bash
set -euo pipefail

OWNER="danilgugu"
GO_MODULES=(
  the-bank-contracts the-bank-go-kit
  the-bank-identity-service the-bank-ledger-service the-bank-transfers-service
  the-bank-fx-service the-bank-gateway-service
)
REPOS=(
  "${GO_MODULES[@]}"
  the-bank-web the-bank-ci the-bank-gitops the-bank-infra the-bank-dev-env
)

cd "$(dirname "$0")"
for repo in "${REPOS[@]}"; do
  if [ -d "$repo/.git" ]; then
    echo "ok      $repo"
  else
    git clone "https://github.com/${OWNER}/${repo}.git"
    echo "cloned  $repo"
  fi
done

modules=()
for module in "${GO_MODULES[@]}"; do
  if [ -f "$module/go.mod" ]; then
    modules+=("./$module")
  fi
done
if [ ${#modules[@]} -eq 0 ]; then
  exit 0
fi
if ! command -v go >/dev/null; then
  echo "go is not installed: skipped go.work"
  exit 0
fi
rm -f go.work go.work.sum
go work init "${modules[@]}"
echo "go.work created with: ${modules[*]}"
