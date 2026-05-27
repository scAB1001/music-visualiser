#!/bin/bash

branch="$(git branch --show-current)"

if [[ -z "$branch" ]]; then
  echo "Not on a branch (detached HEAD). Aborting."
  exit 1
fi

# git fetch origin "$branch"

git status
sleep 2

git diff --cached

git add .

git lg

git commit

git push -u origin "$branch"
