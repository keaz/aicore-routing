#!/bin/sh
# All checks of the package. `LIYANA` is the compiler, by default `liyana` from the PATH.
set -eu
cd "$(dirname "$0")"
liyana=${LIYANA:-liyana}

echo "== fmt"
find src tests examples -name '*.liy' | sort | while read -r file; do
    "$liyana" fmt --check "$file"
done

echo "== check"
"$liyana" check .
for file in examples/*.liy; do
    "$liyana" check "$file"
done

echo "== test"
"$liyana" test .

echo "== examples and leaks"
for file in examples/*.liy; do
    echo "$file"
    "$liyana" run "$file" --check-leaks
done
echo "ok"
