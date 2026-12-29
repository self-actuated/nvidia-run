# nvidia-run

Install the NVIDIA Linux x86-64 driver from its `.run` file on a self-hosted
GitHub Actions runner or directly from a shell. You'll need `lspci`, `curl`,
`sudo`, a compiler, Make, and the headers for the running kernel.

The default is NVIDIA's **open kernel modules**. Blackwell requires them.
For older GPUs such as Maxwell, Pascal, and Volta, set
`NVIDIA_KERNEL_MODULE_TYPE=proprietary`. See
[NVIDIA's guidance on choosing a kernel module](https://developer.nvidia.com/blog/nvidia-transitions-fully-towards-open-source-gpu-kernel-modules/).

## GitHub Actions

```yaml
- uses: self-actuated/nvidia-run@master
```

To use the proprietary modules, set the variable on the step.

```yaml
- uses: self-actuated/nvidia-run@master
  env:
    NVIDIA_KERNEL_MODULE_TYPE: proprietary
```

## Shell

```sh
curl -fsSLO https://raw.githubusercontent.com/self-actuated/nvidia-run/master/setup-nvidia-run.sh
sh ./setup-nvidia-run.sh
```

For proprietary modules, replace the last command with the following.

```sh
NVIDIA_KERNEL_MODULE_TYPE=proprietary sh ./setup-nvidia-run.sh
```

Run `nvidia-smi` to check the GPU and `cat /proc/driver/nvidia/version` to see
which module was loaded. The open variant reports `NVIDIA UNIX Open Kernel Module`.
