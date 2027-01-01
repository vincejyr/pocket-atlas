#!/bin/zsh
# Writes the public page to dist/. A local trips.js (your own year) is never copied, and its script tag is taken out.
set -e
cd ${0:a:h}
rm -rf dist; mkdir dist
sed 's#<!-- personal -->.*<!-- /personal -->##' index.html > dist/index.html
cp timeline.js sample.js share.jpg dist/
me=$([ -f trips.js ] && sed -n "s/^  name: '\(.*\)',.*/\1/p" trips.js || true)
if grep -rqE 'src="trips\.js"|window\.TRAVEL = ' dist || { [ -n "$me" ] && grep -rqi -- "$me" dist; }; then
  echo "Personal data found in dist/. Stopped." >&2; rm -rf dist; exit 1
fi
echo "Built dist/"
