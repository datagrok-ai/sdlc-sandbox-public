#!/bin/sh
# The *-in-queue files act only outside the pull_request event: in the merge group or the queue's own run.
set -e
if [ "$GITHUB_EVENT_NAME" != pull_request ]; then
  if [ -f slow-in-queue ]; then sleep "$(cat slow-in-queue)"; fi
  if [ -f fail-in-queue ]; then echo "planted failure in the queue"; exit 1; fi
fi
a=$(cat a.txt); b=$(cat b.txt)
if [ $((a + b)) -gt 1 ]; then echo "a + b must be <= 1, got $((a + b))"; exit 1; fi
echo ok
