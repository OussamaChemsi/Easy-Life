#!/bin/bash

# Get commit message from argument or use default
COMMIT_MSG="${1:-esypush auto commit}"

git add . 
git commit -m "$COMMIT_MSG"
git push origin main