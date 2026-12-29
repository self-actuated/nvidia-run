#!/bin/sh
# Exercise the installer without a GPU, network access, or root.
set -eu
script=$(cd "$(dirname "$0")" && pwd)/setup-nvidia-run.sh
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
export PATH="$tmp:$PATH"
cat >lspci <<'SH'
#!/bin/sh
echo "00:03.0 $DEVICE: NVIDIA Corporation"
SH
cat >curl <<'SH'
#!/bin/sh
while [ "$1" != -o ]; do shift; done
echo "$3" > url
touch "$2"
SH
cat >sudo <<'SH'
#!/bin/sh
test -x "$2" || exit 1
printf '%s\n' "$@" > args
SH
chmod +x lspci curl sudo

unset NVIDIA_KERNEL_MODULE_TYPE
DEVICE=VGA sh "$script"
grep -q '/XFree86/' url
grep -qx -- '--kernel-module-type=open' args

DEVICE='3D controller' NVIDIA_KERNEL_MODULE_TYPE=proprietary sh "$script"
grep -q '/tesla/' url
grep -qx -- '--kernel-module-type=proprietary' args

rm url args
if NVIDIA_KERNEL_MODULE_TYPE=invalid sh "$script"; then
    echo "Expected invalid module type to fail" >&2
    exit 1
fi
test ! -e url
test ! -e args
