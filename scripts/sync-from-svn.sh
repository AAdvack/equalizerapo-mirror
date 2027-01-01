#!/usr/bin/env bash
set -euo pipefail

SVN_URL="https://svn.code.sf.net/p/equalizerapo/code/"
MIRROR_URL="https://github.com/mirror/equalizerapo.git"
DEST_REMOTE="${DEST_REMOTE:-origin}"

if command -v git-svn >/dev/null 2>&1; then
  echo "Using git-svn against ${SVN_URL}"
  if [ ! -d .git/svn ]; then
    git svn init "$SVN_URL"
  fi
  git svn fetch
  git svn rebase
else
  echo "git-svn not found; falling back to reference mirror ${MIRROR_URL}"
  if ! git remote get-url reference >/dev/null 2>&1; then
    git remote add reference "$MIRROR_URL"
  fi
  git fetch reference --tags
  git merge reference/main --ff-only
fi

git push "$DEST_REMOTE" main --tags
echo "Sync finished."
" instructions">
Bash sync script for SVN or fallback mirror.