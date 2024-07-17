FROM node:current-alpine

ENTRYPOINT []
RUN apk add --no-cache \
    bash \
    curl \
    git \
    jq \
    moreutils \
    openssh \
  && apk add --no-cache yq --repository=http://dl-cdn.alpinelinux.org/alpine/edge/community \
  && npm install -g \
    semantic-release \
    @semantic-release/git \
    @semantic-release/exec \
    @semantic-release/gitlab

COPY scripts/setup_git_access.sh /usr/local/bin/setup-git-access
RUN chmod +x /usr/local/bin/setup-git-access

COPY scripts/terminate_release.sh /usr/local/bin/terminate-release
RUN chmod +x /usr/local/bin/terminate-release

