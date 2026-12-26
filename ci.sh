#!/bin/sh
# All checks of the package. `AIC` is the compiler, by default `aic` from the PATH.
set -eu
cd "$(dirname "$0")"
aic=${AIC:-aic}

echo "== fmt"
find src tests examples -name '*.aic' | sort | while read -r file; do
    "$aic" fmt --check "$file"
done

echo "== check"
"$aic" check .
for file in examples/*.aic; do
    "$aic" check "$file"
done

echo "== test"
"$aic" test .

echo "== examples and leaks"
for file in examples/*.aic; do
    echo "$file"
    "$aic" run "$file" --check-leaks
done
echo "ok"
