FROM ghcr.io/truatpasteurdotfr/docker-rl9-ci:main
MAINTAINER Tru Huynh <tru@pasteur.fr>

RUN yum -y update && yum -y upgrade && yum -y install \
        ncurses freetype fontconfig zlib tcsh rsync \
        mesa-libGL which openssl libxcrypt libxcrypt-compat nss \
        libxcb xcb-util xcb-util-image xcb-util-keysyms xcb-util-renderutil xcb-util-wm xcb-util-cursor libnsl \
        glibc-langpack-en \
    && yum -y clean all && date +"%Y-%m-%d-%H%M" > /last_update


ENV LANG=en_US.UTF-8
ENV LC_ALL=C

