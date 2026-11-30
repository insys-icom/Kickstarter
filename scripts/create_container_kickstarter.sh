#!/bin/bash

DESCRIPTION="Container running the Kickstarter"
CONTAINER_NAME="container_kickstarter"
ROOTFS_LIST="rootfs_list_kickstarter.txt"

PACKAGES_1=(
    "libxcrypt-4.5.2.sh"
    "cacert-2026-11-05.sh"
    "zlib-1.4.sh"
    "tzdb-2026f.sh"
)
PACKAGES_2=(
    "pcre2-10.49.sh"
    "openssl-3.6.5.sh"
    "libffi-3.8.2.sh"
    "certifi.sh"
    "charset-normalizer-3.5.3.sh"
    "idna-3.20.sh"
    "requests-2.34.2.sh"
    "urllib3-2.8.0.sh"
    "paho.mqtt.eclipse-2.2.0.sh"
    "python-jsonpath-2.3.0.sh"
    "cJSON-1.7.19.sh"
    "asyncinotify-4.4.4.sh"
    "mqtt-5.15.2.min.js.sh"
    "apr-1.7.6.sh"
    "expat-2.9.0.sh"
)
PACKAGES_3=(
    "busybox-1.38.0.sh"
    "dropbear-2026.94.sh"
    "metalog-20260902.sh"
    "radvd-2.21.sh"
    "libwebsockets-4.5.8.sh"
    "apr-util-1.6.5.sh"
)
PACKAGES_4=(
    "mosquitto-2.1.4.sh"
    "python-3.15.2.sh"
    "httpd-2.4.69.sh"
)

PACKAGES=(
    PACKAGES_1[@]
    PACKAGES_2[@]
    PACKAGES_3[@]
    PACKAGES_4[@]
)

# in case $1 is "do_nothing" this script will end here
[ "$1" == "do_nothing" ] && return

. $(realpath $(dirname ${BASH_SOURCE[0]}))/create.sh "${@}"
