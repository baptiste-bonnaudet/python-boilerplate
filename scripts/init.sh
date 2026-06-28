#!/usr/bin/env bash
#
# Bootstrap a new project from this template.
#
# Renames the `boilerplate` package to a name of your choice, rewrites every
# reference, then removes the template-only bits (this script, the `init`
# Makefile target, and the template section of the README).
#
# Usage: make init name=my_app
#
set -euo pipefail

OLD_PKG="boilerplate"
OLD_TITLE="Boilerplate"

die() {
	echo "Error: $*" >&2
	exit 1
}

NEW_PKG="${1:-}"
[ -n "$NEW_PKG" ] || die "missing package name. Usage: make init name=my_app"

printf '%s' "$NEW_PKG" | grep -Eq '^[a-z_][a-z0-9_]*$' ||
	die "name must be a valid Python identifier (lowercase letters, digits and underscores, not starting with a digit)."

[ "$NEW_PKG" != "$OLD_PKG" ] || die "name is already '$OLD_PKG'; nothing to do."

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

# Human-readable title, e.g. "my_app" -> "My App".
NEW_TITLE="$(printf '%s' "$NEW_PKG" | tr '_' ' ' |
	awk '{ for (i = 1; i <= NF; i++) $i = toupper(substr($i, 1, 1)) substr($i, 2) } 1')"

# Portable in-place edit (BSD/macOS and GNU sed both lack a shared -i syntax).
replace_in() {
	local file="$1" tmp
	tmp="$(mktemp)"
	sed -e "s/${OLD_PKG}/${NEW_PKG}/g" -e "s/${OLD_TITLE}/${NEW_TITLE}/g" "$file" >"$tmp"
	mv "$tmp" "$file"
}

# Delete everything between two marker lines (inclusive).
strip_block() {
	local file="$1" start="$2" end="$3" tmp
	tmp="$(mktemp)"
	awk -v s="$start" -v e="$end" '
		index($0, s) { skip = 1 }
		!skip
		index($0, e) { skip = 0 }
	' "$file" >"$tmp"
	mv "$tmp" "$file"
}

# 1. Rename the package directory.
if [ -d "src/${OLD_PKG}" ]; then
	if git ls-files --error-unmatch "src/${OLD_PKG}" >/dev/null 2>&1; then
		git mv "src/${OLD_PKG}" "src/${NEW_PKG}"
	else
		mv "src/${OLD_PKG}" "src/${NEW_PKG}"
	fi
fi

# 2. Rewrite references in every tracked text file, skipping the lockfile (uv
#    re-locks on the next sync), the license, and this script.
while IFS= read -r -d '' file; do
	case "$file" in
	uv.lock | LICENSE | scripts/init.sh) continue ;;
	esac
	replace_in "$file"
done < <(git ls-files -z)

# 3. Remove the template-only documentation and Makefile target.
[ -f README.md ] && strip_block README.md "<!-- TEMPLATE:START -->" "<!-- TEMPLATE:END -->"
[ -f Makefile ] && strip_block Makefile "# >>> template-init >>>" "# <<< template-init <<<"

# 4. Remove this script (and the scripts/ directory if it is now empty).
rm -f "$ROOT/scripts/init.sh"
rmdir "$ROOT/scripts" 2>/dev/null || true

echo "Renamed '${OLD_PKG}' -> '${NEW_PKG}' (display name: '${NEW_TITLE}')."
echo "Next: run 'make install' to recreate the virtualenv and refresh uv.lock."
