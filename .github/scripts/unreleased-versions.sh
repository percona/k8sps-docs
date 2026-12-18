#!/bin/sh
# Print lychee arguments for Operator versions that are not released yet.
#
# The docs link to a version before its release exists:
# - pages link to its release notes before the release notes PR is merged;
# - after release in variables.yml is bumped, GitHub links to v{{ release }}
#   point to a tag that doesn't exist yet.
#
# A version counts as unreleased when it has no vX.Y.Z tag in the Operator
# repo and it is one of:
# - the release in variables.yml;
# - a version with a release-X.Y.Z branch in the Operator repo, such as a hotfix;
# - the next patch, minor or major version after the latest tag.
# Other untagged versions, such as typos, are checked as usual and fail.
#
# For each unreleased version, links to its missing release notes file are
# skipped. GitHub links to its tag are checked against the release-X.Y.Z
# branch if it exists, otherwise against main. releases/tag links are skipped.
# GitHub owner and repo names are case-insensitive, so the URL patterns are too.
#
# In GitHub Actions the arguments go to the "args" step output, with a notice
# for each rule. Elsewhere they are printed to stdout.
set -eu

script_dir=$(CDPATH='' cd -- "$(dirname "$0")" && pwd)
cd "$script_dir/../.."

repo=percona/percona-server-mysql-operator
url=https://github.com/$repo.git
rn_dir=docs/ReleaseNotes
rn_prefix=Kubernetes-Operator-for-PS-RN
semver='[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*'
repo_re=$(printf '%s' "$repo" | sed 's/[.-]/\\&/g')

notice() {
  if [ -n "${GITHUB_ACTIONS:-}" ]; then
    printf '::notice title=Check links::%s\n' "$1"
  else
    printf '%s\n' "$1" >&2
  fi
}

refs=$(git ls-remote --refs "$url" 'refs/tags/v*' 'refs/heads/release-*')
tags=$(printf '%s\n' "$refs" | sed -n "s#.*refs/tags/v\($semver\)\$#\1#p" | sort -V)
if [ -z "$tags" ]; then
  echo "unreleased-versions: cannot read the release tags of $repo" >&2
  exit 1
fi
latest=$(printf '%s\n' "$tags" | tail -n 1)
branches=$(printf '%s\n' "$refs" | sed -n "s#.*refs/heads/release-\($semver\)\$#\1#p")
release=$(sed -n "s/^release:[[:space:]]*[\"']*\($semver\).*/\1/p" variables.yml)
next=$(printf '%s\n' "$latest" | awk -F. '{ printf "%d.%d.%d\n%d.%d.0\n%d.0.0\n", $1, $2, $3 + 1, $1, $2 + 1, $1 + 1 }')
candidates=$(printf '%s\n%s\n%s\n' "$release" "$branches" "$next" | sort -uV)

linked=$(grep -rhoE "${rn_prefix}[0-9]+\.[0-9]+\.[0-9]+\.md" docs snippets | sed -E "s/^${rn_prefix}//; s/\.md$//" | sort -u)

args=""
for v in $(printf '%s\n%s\n' "$release" "$linked" | sort -uV); do
  if printf '%s\n' "$tags" | grep -qxF "$v"; then continue; fi
  if ! printf '%s\n' "$candidates" | grep -qxF "$v"; then continue; fi
  re=$(printf '%s' "$v" | sed 's/\./\\./g')
  if [ ! -f "$rn_dir/$rn_prefix$v.md" ]; then
    args="$args --exclude '/ReleaseNotes/${rn_prefix}${re}\.md(#.*)?\$'"
    notice "Skipped links to $rn_dir/$rn_prefix$v.md: version $v is not released and its release notes aren't merged yet."
  fi
  if printf '%s\n' "$branches" | grep -qxF "$v"; then ref=release-$v; else ref=main; fi
  args="$args --remap '(?i)^https://github\.com/${repo_re}/(blob|tree|raw)/v${re}(/|\$) https://github.com/$repo/\${1}/$ref/'"
  args="$args --remap '(?i)^https://raw\.githubusercontent\.com/${repo_re}/v${re}(/|\$) https://raw.githubusercontent.com/$repo/$ref/'"
  args="$args --exclude '(?i)^https://github\.com/${repo_re}/releases/tag/v${re}/?\$'"
  notice "Checked GitHub links to v$v against $ref: the tag doesn't exist yet."
done

if [ -n "${GITHUB_OUTPUT:-}" ]; then
  printf 'args=%s\n' "$args" >> "$GITHUB_OUTPUT"
else
  printf '%s\n' "$args"
fi
