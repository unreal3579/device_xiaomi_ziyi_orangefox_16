
#!/system/bin/sh

exec >> /tmp/wpss_setup.log 2>&1
set -x

LOG_TAG="[wlan-wpss]"

log_msg() {
    echo "$LOG_TAG $1" > /dev/kmsg
}

log_msg "Starting WPSS initialization"

# Wait for firmware and ICNSS sysfs nodes.
i=0
while [ "$i" -lt 90 ]; do
    if [ -f /firmware/image/wpss.mdt ] &&
       [ -e /sys/module/firmware_class/parameters/path ] &&
       [ -e /sys/kernel/icnss/wlan_en_delay ] &&
       [ -e /sys/kernel/icnss/wpss_boot ] &&
       [ -e /sys/class/remoteproc/remoteproc3/state ]; then
        break
    fi

    sleep 1
    i=$((i + 1))
done

if [ ! -f /firmware/image/wpss.mdt ]; then
    log_msg "ERROR: WPSS firmware not found"
    exit 1
fi

if [ ! -e /sys/kernel/icnss/wlan_en_delay ] ||
   [ ! -e /sys/kernel/icnss/wpss_boot ] ||
   [ ! -e /sys/class/remoteproc/remoteproc3/state ]; then
    log_msg "ERROR: Required ICNSS/remoteproc sysfs nodes missing"
    exit 1
fi

# Configure firmware loader.
if ! echo /firmware/image > /sys/module/firmware_class/parameters/path; then
    log_msg "ERROR: Failed to set firmware search path"
    exit 1
fi

# Configure WLAN enable delay.
if ! echo 1000 > /sys/kernel/icnss/wlan_en_delay; then
    log_msg "ERROR: Failed to set WLAN enable delay"
    exit 1
fi

# Avoid restarting an already running WPSS.
if [ "$(cat /sys/class/remoteproc/remoteproc3/state)" != "running" ]; then
    log_msg "Starting WPSS"

    if ! echo 1 > /sys/kernel/icnss/wpss_boot; then
        log_msg "ERROR: Failed to start WPSS"
        exit 1
    fi
fi

# Wait for remoteproc.
i=0
while [ "$i" -lt 30 ]; do
    state=$(cat /sys/class/remoteproc/remoteproc3/state 2>/dev/null)

    if [ "$state" = "running" ]; then
        log_msg "WPSS successfully started"
        setprop twrp.wlan.wpss.ready true
        exit 0
    fi

    sleep 1
    i=$((i + 1))
done

log_msg "ERROR: WPSS startup timeout; state=$state"
setprop twrp.wlan.wpss.ready false
exit 1

