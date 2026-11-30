#/bin/sh

# use wget to check for an updated packet
wget_check() {
    wget "$2" -q -O - | grep -qzoP "$3"
    [ "$?" != 0 ] && echo -en "$1: new version available on $2\n"
}

# wget_check <URL to check> <text to parse in the retrieved HTML>  <additional wget parameter>
wget_check "asyncinotify" "https://api.github.com/repos/ProCern/asyncinotify/releases/latest"               '"tag_name": "v4.4.4"'
wget_check "busybox"      "https://busybox.net"                                                             "</li>\n\n  <li><b>13 May 2026 -- BusyBox 1.38.0"
wget_check "cacert"       "https://curl.se/docs/caextract.html"                                             "Thu Nov 5 04:12:01 2026 GMT"
wget_check "charset"      "https://api.github.com/repos/jawah/charset_normalizer/releases/latest"           '"tag_name": "3.5.3"'
wget_check "cJSON"        "https://api.github.com/repos/DaveGamble/cJSON/releases/latest"                   '"tag_name": "v1.7.19"'
wget_check "dropbear"     "https://matt.ucc.asn.au/dropbear/dropbear.html"                                  "Latest is 2026.94"
wget_check "idna"         "https://api.github.com/repos/kjd/idna/releases/latest"                           '"tag_name": "v3.20"'
wget_check "libffi"       "https://api.github.com/repos/libffi/libffi/releases/latest"                      '"tag_name": "v3.8.2"'
# libwebsockets 4.5.8
wget_check "libxcrypt"    "https://api.github.com/repos/besser82/libxcrypt/releases/latest"                 '"tag_name": "v4.5.2"'
wget_check "metalog"      "https://api.github.com/repos/hvisage/metalog/releases/latest"                    "20260902"
wget_check "mosquitto"    "https://mosquitto.org/download"                                                  "mosquitto-2.1.4.tar.gz"
# mqtt 5.15.2
wget_check "openssl"      "https://www.openssl.org/source"                                                  "openssl-3.6.5.tar.gz"
wget_check "paho-mqtt"    "https://api.github.com/repos/eclipse-paho/paho.mqtt.python/releases/latest"      '"tag_name": "v2.2.0"'
wget_check "pcre2"        "https://api.github.com/repos/PhilipHazel/pcre2/releases/latest"                  '"tag_name": "pcre2-10.49"'
wget_check "python"       "https://docs.python.org/3/"                                                      "Python 3.15.2 documentation"
wget_check "jsonpath"     "https://api.github.com/repos/jg-rp/python-jsonpath/releases/latest"              '"tag_name": "v2.3.0"'
wget_check "radvd"        "https://radvd.litech.org"                                                        "2026/05/25: Release v2.21"
wget_check "requests"     "https://api.github.com/repos/psf/requests/releases/latest"                       '"tag_name": "v2.34.2"'
wget_check "timezone"     "https://www.iana.org/time-zones"                                                 "2026f"
wget_check "urllib3"      "https://api.github.com/repos/urllib3/urllib3/releases/latest"                    '"tag_name": "2.8.0"'
wget_check "zlib"         "https://www.zlib.net"                                                            "zlib 1.4"
