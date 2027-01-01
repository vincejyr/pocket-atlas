#!/bin/zsh
# Builds the page and copies it into the vcent.in Jekyll repo as /pocket-atlas/.
# Review with `git -C ../Vcent diff`, then commit + push only that folder.
set -e
here=${0:a:h}; "$here/build.sh"
dest="$here/../Vcent/pocket-atlas"; mkdir -p "$dest"
# vcent.in only: add the site's cookieless PostHog snippet (this repo stays analytics-free).
{ printf -- '---\nlayout: null\ntitle: Pocket Atlas\n---\n'; sed 's#</body>#{% include analytics.html %}\n</body>#' "$here/dist/index.html"; } > "$dest/index.html"
cp "$here/dist/timeline.js" "$here/dist/sample.js" "$here/dist/share.jpg" "$dest/"
grep -q 'include analytics.html' "$dest/index.html" || { echo "analytics include missing" >&2; exit 1; }
grep -q 'class="ph-no-capture"' "$dest/index.html" || { echo "ph-no-capture missing: clicks would record place names" >&2; exit 1; }
echo "Copied to $dest"
