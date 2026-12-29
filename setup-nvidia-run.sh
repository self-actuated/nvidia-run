#!/bin/sh
set -eu

module_type=${NVIDIA_KERNEL_MODULE_TYPE:-open}
case "$module_type" in
    open|proprietary) ;;
    *)
        echo "NVIDIA_KERNEL_MODULE_TYPE must be open or proprietary" >&2
        exit 2
        ;;
esac

devices=$(lspci)
if printf '%s\n' "$devices" | grep -q "3D controller"; then
    url=https://us.download.nvidia.com/tesla/580.65.06/NVIDIA-Linux-x86_64-580.65.06.run
else
    url=https://us.download.nvidia.com/XFree86/Linux-x86_64/580.76.05/NVIDIA-Linux-x86_64-580.76.05.run
fi

echo "Installing NVIDIA drivers with $module_type kernel modules"
installer=$(mktemp ./NVIDIA-Linux-x86_64.run.XXXXXX)
trap 'rm -f "$installer"' EXIT
curl -fsSL --retry 3 -o "$installer" "$url"
chmod +x "$installer"

sudo -E "$installer" \
    --accept-license \
    --ui=none \
    --no-questions \
    --no-x-check \
    --no-check-for-alternate-installs \
    --no-nouveau-check \
    --no-install-compat32-libs \
    --kernel-module-type="$module_type"
