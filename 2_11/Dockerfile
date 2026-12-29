
FROM ubuntu:26.04

LABEL version=0.0.1
ARG USERNAME=ddu
ARG GROUPNAME=$USERNAME
ARG USER_UID=1001
ARG USER_GID=$USER_UID
ARG HOME_DIR=/home/$USERNAME

RUN set -eux \
  && apt-get -y update \
  && apt-get -y dist-upgrade \
  && apt-get -y -q install curl unzip \
  && apt-get clean \
  && rm -rf /var/lib/apt/lists/*

RUN groupadd --gid $USER_GID $GROUPNAME \
    && useradd --create-home $USERNAME --gid $USER_GID --shell /bin/bash --uid $USER_UID 

USER $USERNAME

WORKDIR $HOME_DIR/tools

COPY --chown=$USERNAME:$GROUPNAME download-binaries-script.sh .

RUN $HOME_DIR/tools/download-binaries-script.sh
    
RUN echo "export PATH=$PATH:${HOME_DIR}/tools" >> ~/.bashrc


WORKDIR $HOME_DIR
