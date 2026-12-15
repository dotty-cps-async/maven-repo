#!/bin/bash
# usage: ./add-release.sh <staging dir>
#
# Adds a release staged by `sbt +publishSigned` (with `publishTo := localStaging.value`,
# e.g. <project>/target/sona-staging) to this repository, and writes maven-metadata.xml
# (+ .md5, .sha1) for each artifact of io.github.dotty-cps-async.
# Files already here are never replaced: a file with the same path and different content
# is an error. Commit and push the result.
set -e
REPO=$(cd "$(dirname "$0")" && pwd)
SRC=$(cd "$1" && pwd)
G=io.github.dotty-cps-async
GDIR=io/github/dotty-cps-async

[ -d "$SRC/$GDIR" ] || { echo "no $GDIR in $SRC" >&2; exit 1; }

cd "$SRC"
files=$(find -L "$GDIR" -type f ! -name 'maven-metadata.xml*')
if echo "$files" | grep -q -- '-SNAPSHOT/'; then
  echo "$SRC has -SNAPSHOT versions" >&2; exit 1
fi
for f in $files; do
  if [ -e "$REPO/$f" ] && ! cmp -s "$f" "$REPO/$f"; then
    echo "$f: a different file is already in the repository" >&2; exit 1
  fi
done
added=0
for f in $files; do
  if [ ! -e "$REPO/$f" ]; then
    mkdir -p "$REPO/$(dirname "$f")"
    cp "$f" "$REPO/$f"
    added=$((added+1))
  fi
done
echo "added $added files"

cd "$REPO/$GDIR"
NOW=$(date -u +%Y%m%d%H%M%S)
for a in */; do
  a=${a%/}
  versions=$(ls -d "$a"/*/ | xargs -n1 basename | sort -V)
  latest=$(echo "$versions" | tail -1)
  {
    echo '<?xml version="1.0" encoding="UTF-8"?>'
    echo '<metadata>'
    echo "  <groupId>$G</groupId>"
    echo "  <artifactId>$a</artifactId>"
    echo '  <versioning>'
    echo "    <latest>$latest</latest>"
    echo "    <release>$latest</release>"
    echo '    <versions>'
    for v in $versions; do echo "      <version>$v</version>"; done
    echo '    </versions>'
    echo "    <lastUpdated>$NOW</lastUpdated>"
    echo '  </versioning>'
    echo '</metadata>'
  } > "$a/maven-metadata.xml.new"
  # keep the old file (and its lastUpdated) when the versions did not change
  if [ -e "$a/maven-metadata.xml" ] && diff -q <(grep -v lastUpdated "$a/maven-metadata.xml") <(grep -v lastUpdated "$a/maven-metadata.xml.new") > /dev/null; then
    rm "$a/maven-metadata.xml.new"
  else
    mv "$a/maven-metadata.xml.new" "$a/maven-metadata.xml"
    { md5 -q "$a/maven-metadata.xml" 2>/dev/null || md5sum "$a/maven-metadata.xml" | cut -d" " -f1; } > "$a/maven-metadata.xml.md5"
    shasum -a 1 "$a/maven-metadata.xml" | cut -d' ' -f1 > "$a/maven-metadata.xml.sha1"
  fi
done
