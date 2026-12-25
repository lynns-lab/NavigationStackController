#!/bin/bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
    echo "Usage: $0 'platform=macOS|platform=iOS Simulator,id=<UDID>' [xcodebuild options...]" >&2
    exit 64
fi

destination=$1
shift
repo_root=$(cd "$(dirname "$0")/.." && pwd)

# Passing the package root selects its test action instead of the example workspace.
xcodebuild -workspace "$repo_root" -scheme NavigationStackController -testPlan NavigationStackController \
    -destination "$destination" "$@" test
