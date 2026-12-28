#!/bin/sh

if [ -z "`/bin/pidof sway`" ] ; then

    /usr/bin/logger -t minimyth -p "local0.info" "[sway.sh] Kicking sway to start ..."

    # Make sure wlroots uses the DRM/libinput backends (and not X11/Wayland
    # nested backends because of leftover DISPLAY/WAYLAND_DISPLAY variables)
    unset DISPLAY WAYLAND_DISPLAY WAYLAND_SOCKET
    export XDG_RUNTIME_DIR=/var/run/xdg/minimyth
    export LIBSEAT_BACKEND=seatd
    export WLR_BACKENDS=drm,libinput

    exec sway -c "${1:-/etc/sway-minimal.conf}" > /var/log/sway.log 2>&1

else

    /usr/bin/logger -t minimyth -p "local0.info" "[sway.sh] sway already running ..."

fi
