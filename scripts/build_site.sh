#!/usr/bin/env bash
# SPDX-License-Identifier: LGPL-3.0-or-later WITH LGPL-3.0-linking-exception
#
# Builds the archive's site into site/ (or $1):
#  1. stages the Markdown pages and the licence texts into build/docs/: of the contributions only the category tables
#     and NOTES.md, their links to delivered files pointed at the files in git on GitHub (link_originals.py), so the
#     site, at most 1 GB on GitHub Pages, carries no originals; without the per-pin viewer READMEs;
#  2. builds them with Zensical (zensical.toml), --strict, so a broken link or anchor fails;
#  3. serves every pinned gr4-present viewer once, at viewer/<commit>/, and each deck, <contribution>/, as plain
#     files beside a small index.html that opens it in the viewer `viewer:` in <contribution>/zenodo.yml names:
#     viewer/<commit>/?presentation=<path to the deck>. Assembled here rather than in git, so the deck stays
#     byte-for-byte what was delivered and archived, and the full viewer (index.wasm ~190 MB) is served once, not per
#     deck (GitHub Pages publishes at most 1 GB).
#
# A viewer is viewer/<commit>/: either the vendored files, or only VERSION (written by gr4-present's
# scripts/update_viewer.sh), whose release archive is fetched here and refused unless its SHA-256 is the pinned one.
#
# SITE, the address the site is served at, defaults to zensical.toml's site_url.
set -euo pipefail
shopt -s nullglob

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
cd "$root"
out=$(realpath -m "${1:-site}")
site=${SITE:-$(sed -n 's/^site_url[[:space:]]*=[[:space:]]*"\(.*[^/]\)\/\{0,1\}"[[:space:]]*$/\1/p' zensical.toml)}
cache=${GR4_VIEWER_CACHE:-$root/build/viewer-cache}
viewer_files=(index.html index.js index.wasm gr4-serviceworker.js manifest.webmanifest icon.png)

stage=build/docs
rm -rf "$stage"
mkdir -p "$stage"
for page in README.md CONTRIBUTING.md; do
    [ ! -f "$page" ] || cp "$page" "$stage/"
done
for tree in books software LICENSES; do
    [ -d "$tree" ] || continue
    find "$tree" -type f -print0 | xargs -0 -r cp --parents -t "$stage"
done
# of the contributions only the tables and the notes: the originals stay in git and the pages link them there
for tree in conferences lectures reports talks fc2wg misc; do
    [ -d "$tree" ] || continue
    cp --parents "$tree/README.md" "$stage/"
    find "$tree" -name NOTES.md -print0 | xargs -0 -r cp --parents -t "$stage"
done
repository=$(sed -n 's/^repo_url[[:space:]]*=[[:space:]]*"\(.*[^/]\)\/\{0,1\}"[[:space:]]*$/\1/p' zensical.toml)
python3 scripts/link_originals.py "$stage" "$repository"
mkdir -p "$stage/stylesheets"
cp scripts/site.css "$stage/stylesheets/site.css"
# only the READMEs of the tooling directories: site/viewer/<commit>/ is where the viewers are served
for page in scripts/README.md viewer/README.md; do
    [ ! -f "$page" ] || cp --parents "$page" "$stage/"
done

# Zensical writes to site_dir (site/, inside the project); another output directory receives it afterwards
zensical build --strict --clean
if [ "$out" != "$root/site" ]; then
    rm -rf "$out"
    mv "$root/site" "$out"
fi

# viewer/<commit>/ → site/viewer/<commit>/: the vendored files, or the pinned release archive checked by SHA-256
serve_viewer() {
    local short=$1 dir=viewer/$1 dest=$out/viewer/$1 source=$cache/$1
    [ ! -f "$dest/index.html" ] || return 0
    if [ -f "$dir/index.html" ]; then
        source=$dir
    elif [ ! -f "$dir/VERSION" ]; then
        echo "::error::viewer/$short/ has neither the viewer's files nor a VERSION pin" >&2
        exit 1
    elif [ ! -f "$source/index.html" ]; then
        local release archive sha tmp
        release=$(awk '/^release:/ {print $2}' "$dir/VERSION")
        archive=$(awk '/^archive:/ {print $2}' "$dir/VERSION")
        sha=$(awk '/^archive:/ {print $4}' "$dir/VERSION")
        tmp=$(mktemp -d)
        curl -fsSL --retry 3 -o "$tmp/$archive" "https://github.com/RalphSteinhagen/gr4-present/releases/download/$release/$archive"
        echo "$sha  $tmp/$archive" | sha256sum -c --quiet - || {
            echo "::error::viewer/$short/VERSION: gr4-present's $release/$archive is no longer the pinned build; pin a tagged release" >&2
            exit 1
        }
        tar -xzf "$tmp/$archive" -C "$tmp"
        mkdir -p "$source"
        for file in "${viewer_files[@]}"; do
            cp "$tmp/${archive%.tar.gz}/$file" "$source/"
        done
        rm -rf "$tmp"
    fi
    mkdir -p "$dest"
    for file in "${viewer_files[@]}"; do
        cp "$source/$file" "$dest/"
    done
    sed -i "s|<meta name=\"gr4-site\" content=\"[^\"]*\" />|<meta name=\"gr4-site\" content=\"$site/viewer/$short/\" />|" "$dest/index.html"
    grep -q "content=\"$site/viewer/$short/\"" "$dest/index.html" || {
        echo "::error::$dest/index.html has no gr4-site address to replace" >&2
        exit 1
    }
    echo "$site/viewer/$short/: $(du -sh "$dest" | cut -f1)"
}

# conferences/, lectures/, talks/, fc2wg/ and misc/ are flat, <category>/<contribution>/; reports/ by year, reports/YYYY/<contribution>/
for manifest in {conferences,lectures,talks,fc2wg,misc}/*/index.yml reports/*/*/index.yml; do
    deck=$(dirname "$manifest")
    sidecar=$deck/zenodo.yml
    viewer=$(sed -n 's/^viewer:[[:space:]]*"\{0,1\}\([0-9a-f]\{7,40\}\)"\{0,1\}.*$/\1/p' "$sidecar" 2>/dev/null || true)
    [ -n "$viewer" ] || {
        echo "::error::$deck: $sidecar names no viewer (viewer: \"<commit>\")" >&2
        exit 1
    }
    [ -d "viewer/$viewer" ] || {
        echo "::error::$sidecar names viewer $viewer, but viewer/$viewer/ is missing" >&2
        exit 1
    }
    [ ! -e "$deck/index.html" ] || {
        echo "::error::$deck has its own index.html, where the site puts the entry page" >&2
        exit 1
    }
    serve_viewer "$viewer"
    [ ! -e "$out/$deck/index.html" ] || {
        echo "::error::$deck: the site already has a page there (a README.md?); a deck's notes are NOTES.md" >&2
        exit 1
    }
    mkdir -p "$out/$deck"
    cp -r "$deck/." "$out/$deck/"

    # from viewer/<commit>/ the deck is ../../<deck>; from the deck the site's root is one ../ per level of <deck>
    levels=${deck//[^\/]/}
    up=..
    for ((level = 0; level < ${#levels}; ++level)); do up=$up/..; done
    target="$up/viewer/$viewer/?presentation=../../$deck"
    title=$(sed -n 's/^title:[[:space:]]*//p' "$manifest" | head -n 1)
    {
        echo '<!doctype html>'
        echo '<meta charset="utf-8">'
        echo "<title>$title</title>"
        echo "<meta http-equiv=\"refresh\" content=\"0; url=$target\">"
        echo "<link rel=\"canonical\" href=\"$site/viewer/$viewer/?presentation=../../$deck\">"
        echo "<p><a href=\"$target\">$title — the live slides</a></p>"
    } >"$out/$deck/index.html"
    echo "$site/$deck/ opens viewer $viewer"
done

touch "$out/.nojekyll"
