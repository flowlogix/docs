#!/bin/sh
# Creates modules/ with symlinks to local checkouts of docs-template, jbake-maven and flowlogix,
# instead of checking them out as git submodules.
#
# Usage: ./link-modules.sh [directory containing the checkouts]
#        (defaults to the parent directory of this repository)
set -e

root=$(cd "$(dirname "$0")" && pwd)
src=$(cd "${1:-$root/..}" && pwd)
modules="$root/modules"

for checkout in docs-template jbake-maven flowlogix; do
    if [ ! -d "$src/$checkout" ]; then
        echo "error: $src/$checkout not found" >&2
        exit 1
    fi
done

if [ -n "$(ls -A "$modules" 2>/dev/null)" ]; then
    echo "error: $modules already exists, move it out of the way first" >&2
    exit 1
fi

mkdir -p "$modules/docs-template" "$modules/jbake-maven" "$modules/flowlogix"

for dir in assets cdn-deps-versions templates; do
    ln -s "$src/docs-template/$dir" "$modules/docs-template/$dir"
done
ln -s "$src/jbake-maven/pom.xml" "$modules/jbake-maven/pom.xml"
for dir in flowlogix-jee flowlogix-datamodel jee-examples; do
    ln -s "$src/flowlogix/$dir" "$modules/flowlogix/$dir"
done

echo "modules/ linked to checkouts in $src"
