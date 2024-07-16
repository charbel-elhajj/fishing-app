#!/usr/bin/env bash

set -e
set -v

eval $(ssh-agent -s)
chmod 400 $GIT_SSH_PRIVATE_KEY
ssh-add $GIT_SSH_PRIVATE_KEY
mkdir -p ~/.ssh
chmod 700 ~/.ssh
git config --global user.email "ci@fishmate.app"
git config --global user.name "Gitlab CI"
ssh-keyscan -t rsa gitlab.com >> ~/.ssh/known_hosts
