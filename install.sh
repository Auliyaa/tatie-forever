#!/usr/bin/env bash
# Copy the addon into a World of Warcraft folder, for testing.
set -euo pipefail

ADDON=TatieForever
SOURCE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)

usage() {
	cat <<EOF
Usage: ${0##*/} <wow folder>

The folder can be "World of Warcraft", its "_forever_" folder, or "AddOns".
Example: ./install.sh ~/Games/world-of-warcraft/drive_c/Program\ Files\ \(x86\)/World\ of\ Warcraft
EOF
}

die() { echo "Error: $*" >&2; exit 1; }

# Print the entry of folder $1 named $2 whatever its case, or fail. Under Wine
# the folder may be "Interface/Addons", which Linux sees as a different name.
child() {
	local entry name
	for entry in "$1"/*; do
		name=${entry##*/}
		if [[ -d $entry && ${name,,} == "${2,,}" ]]; then
			printf '%s\n' "$entry"
			return
		fi
	done
	return 1
}

case ${1:-} in
	-h | --help) usage; exit ;;
	"") usage >&2; exit 1 ;;
esac
[[ $# -eq 1 ]] || die "one folder expected. Put quotes around a path with spaces."
[[ -d $1 ]] || die "no such folder: $1"
target=$(cd "$1" && pwd -P)

name=${target##*/}
if [[ ${name,,} != addons ]]; then
	if forever=$(child "$target" _forever_); then
		target=$forever
	elif [[ ${name,,} != _forever_ ]]; then
		die "no _forever_ folder in $target. Is WoW Forever installed there?"
	fi
	interface=$(child "$target" Interface) || interface=$target/Interface
	target=$(child "$interface" AddOns) || target=$interface/AddOns
fi
target=$target/$ADDON

if [[ -e $target && $(cd "$target" && pwd -P) == "$SOURCE" ]]; then
	die "the game already uses this very folder, there is nothing to copy."
fi

# The .toc lists every file the game loads
version=dev-$(git -C "$SOURCE" describe --tags --always --dirty 2>/dev/null || date +%Y%m%d-%H%M)
mkdir -p "$target"
sed "s|@project-version@|$version|" "$SOURCE/$ADDON.toc" >"$target/$ADDON.toc"
# Loaded by the game without being listed in the .toc
cp "$SOURCE/Bindings.xml" "$target/Bindings.xml"
count=2
while IFS= read -r file; do
	file=${file%$'\r'}
	[[ -z $file || $file == \#* ]] && continue
	file=${file//\\//}
	mkdir -p "$target/$(dirname "$file")"
	cp "$SOURCE/$file" "$target/$file"
	count=$((count + 1))
done <"$SOURCE/$ADDON.toc"

echo "Copied $count files ($version) to $target"
echo "Type /reload in game. After the first install, or when a file was added, restart the game."
