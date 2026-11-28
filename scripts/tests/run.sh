#!/usr/bin/env -S nix --extra-experimental-features "nix-command flakes" shell nixpkgs#bash nixpkgs#coreutils nixpkgs#diffutils nixpkgs#gawk nixpkgs#git --command bash
# shellcheck shell=bash
# Tests scripts/update-readme and scripts/lint-readme against the fixtures
# here, and compares their output with expected/. GitHub is the stand-in
# fake-gh; nix comes from the host.
#
#   scripts/tests/run.sh            run the tests
#   scripts/tests/run.sh --update   record the current output as expected
#
# UPDATE_README and LINT_README name other builds of the two scripts.
set -euo pipefail

die() { echo "$*" >&2; exit 1; }

here="$(cd "$(dirname "$0")" && pwd)"
gen="${UPDATE_README:-$here/../update-readme}"
lint="${LINT_README:-$here/../lint-readme}"
export GH="$here/fake-gh" UPDATE_README="$gen"
update=0
failed=0

# check NAME COMMAND...: runs COMMAND, and compares its stdout and exit
# status with expected/NAME.
check() {
  local name="$1" status=0
  shift
  "$@" > "$work/out" || status=$?
  echo "exit $status" >> "$work/out"
  if [ "$update" = 1 ]; then
    cp "$work/out" "$here/expected/$name"
    echo "recorded $name"
  elif diff -u "$here/expected/$name" "$work/out"; then
    echo "ok       $name"
  else
    echo "FAILED   $name"
    failed=$((failed + 1))
  fi
}

# commit DATE MESSAGE: commits everything at a fixed date.
commit() {
  git add -A
  GIT_AUTHOR_DATE="$1T12:00:00Z" GIT_COMMITTER_DATE="$1T12:00:00Z" \
    git -c user.name=Test -c user.email=test@example.invalid commit --quiet -m "$2"
}

# A git repository with a history: two patches leave plain/ with an
# Applied-Upstream trailer, one leaves carried/ without one, and mixed/
# arrives last. The icons are the repository's own.
make_shelf() {
  local repo="$1"
  cp -r "$here/shelf" "$repo"
  mkdir -p "$repo/.github"
  cp -r "$here/../../.github/icons" "$repo/.github/icons"
  cd "$repo"
  git init --quiet --initial-branch=main
  git remote add origin https://github.com/example/collection.git
  mv pkgs/mixed "$work/mixed"
  commit 2025-11-01 "Add the packages"
  git rm --quiet pkgs/plain/first.patch && sed -i '/^first.patch$/d' pkgs/plain/series
  commit 2025-12-02 "plain: drop first.patch, merged upstream

Applied-Upstream: commit:1111111"
  git rm --quiet pkgs/plain/second.patch && sed -i '/^second.patch$/d' pkgs/plain/series
  commit 2025-12-11 "plain: drop second.patch, merged upstream

Applied-Upstream: commit:2222222"
  git rm --quiet pkgs/carried/dropped.patch && sed -i '/^dropped.patch$/d' pkgs/carried/series
  commit 2025-12-21 "carried: drop dropped.patch, its PR closed"
  mv "$work/mixed" pkgs/mixed
  commit 2026-01-01 "Add mixed"
  cd - >/dev/null
}

make_empty() {
  cp -r "$here/empty" "$1"
  mkdir -p "$1/.github"
  cp -r "$here/../../.github/icons" "$1/.github/icons"
  git -C "$1" init --quiet
  git -C "$1" remote add origin git@github.com:example/empty.git
  (cd "$1" && commit 2026-01-01 "Start")
}

main() {
  [ "${1:-}" != --update ] || update=1
  [ $# -eq 0 ] || [ "$update" = 1 ] || die "usage: run.sh [--update]"
  work="$(mktemp -d)"
  trap 'rm -rf "$work"' EXIT
  make_shelf "$work/shelf"
  make_empty "$work/empty"

  # The README, then the hero picture's two SVGs.
  local show='cd "$1" && "$2" 2>/dev/null && cat README.md .github/assets/hero-light.svg .github/assets/hero-dark.svg'
  check shelf.md bash -c "$show" _ "$work/shelf" "$gen"
  check empty.md bash -c "$show" _ "$work/empty" "$gen"
  check usage.txt "$gen" --bogus

  # What a package must declare: a category, a known field, an icon that
  # is in .github/icons. Each copy breaks one thing; the message goes to
  # stderr, so it is captured with it.
  local fail='cd "$1" && "$2" 2>&1'
  cp -r "$work/shelf" "$work/no-category"
  sed -i 's/readme.category = "libraries";/readme = { };/' "$work/no-category/flake.nix"
  check no-category.txt bash -c "$fail" _ "$work/no-category" "$gen"
  cp -r "$work/shelf" "$work/old-field"
  sed -i 's/readme.category = "fonts";/readme = { category = "fonts"; image = "x.png"; };/' "$work/old-field/flake.nix"
  check old-field.txt bash -c "$fail" _ "$work/old-field" "$gen"
  cp -r "$work/shelf" "$work/no-icon"
  sed -i 's|icon = "lucide/gamepad";|icon = "lucide/not-copied";|' "$work/no-icon/flake.nix"
  check no-icon.txt bash -c "$fail" _ "$work/no-icon" "$gen"

  for file in "$here"/lint/*.md; do
    check "lint-$(basename "$file" .md).txt" bash -c 'cd "$1" && "$2" --offline "$3"' _ "$here/lint" "$lint" "$(basename "$file")"
  done

  # Online: the generated blocks and the hero picture, in the shelf
  # repository.
  (cd "$work/shelf" && "$gen")
  check lint-online-current.txt bash -c 'cd "$1" && "$2" README.md' _ "$work/shelf" "$lint"
  (cd "$work/shelf" && "$gen" && sed -i 's/ Games$/ Gamez/' README.md)
  check lint-online-edited-block.txt bash -c 'cd "$1" && "$2" README.md' _ "$work/shelf" "$lint"
  (cd "$work/shelf" && "$gen" && sed -i 's/fill-opacity="0.85"/fill-opacity="0.5"/' .github/assets/hero-light.svg)
  check lint-online-stale-picture.txt bash -c 'set -o pipefail; cd "$1" && "$2" README.md 2>&1 | sed "s|^lint-readme: .*/update-readme failed|lint-readme: update-readme failed|"' _ "$work/shelf" "$lint"

  [ "$failed" = 0 ] || die "$failed failed"
}

main "$@"
