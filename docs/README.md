# Debian ISO Remaster

Tool for remastering Debian live ISO images.

## Features

- Supports Debian, Ubuntu and derivatives
- Automated workflow: mount, extract, modify, rebuild
- Interactive chroot shell for manual modifications
- Automatic mode for scripts and CI/CD
- Clean installation via .deb package

## Quick Install

Download the latest .deb from Releases:

    wget https://github.com/gnofle/debian-iso-remaster/releases/latest/download/debian-iso-remaster_1.0.0_all.deb
    sudo dpkg -i debian-iso-remaster_1.0.0_all.deb
    sudo apt-get install -f

Or install dependencies manually:

    sudo apt install squashfs-tools xorriso rsync python3

## Basic Usage

Interactive remastering:

    sudo debian-iso-remaster -i debian-live.iso -o my-distro.iso

Inside the chroot shell:

    apt-get update
    apt-get install -y htop vim neofetch
    exit

The script automatically rebuilds the ISO after you exit.

## Command Options

| Option | Description |
|--------|-------------|
| -i, --input FILE | Input ISO path |
| -o, --output FILE | Output ISO path |
| -w, --workdir DIR | Working directory (default: /tmp/...) |
| -v, --volid LABEL | ISO volume label |
| --no-cleanup | Keep working directory after finish |
| --skip-chroot | Extract only, skip interactive shell |

## Examples

### With custom working directory

    sudo debian-iso-remaster -i input.iso -o output.iso -w /mnt/tmp -v "MY-DISTRO"

### Automatic mode (no interaction)

    sudo debian-iso-remaster -i input.iso -o output.iso --skip-chroot --no-cleanup

Then use the helper to run commands:

    WORK=$(ls -d /tmp/debian-iso-remaster-* | tail -1)
    sudo debian-iso-remaster-exec "$WORK/squashfs-root" "apt-get update && apt-get install -y htop"

### Install packages from list

Create a file with one package per line:

    # my-packages.list
    htop
    vim
    neofetch

Then inside chroot:

    python3 /usr/share/debian-iso-remaster/install-packages.py -f my-packages.list

## Build from Source

    git clone https://github.com/gnofle/debian-iso-remaster.git
    cd debian-iso-remaster
    make build
    sudo make install

Or use the build script directly:

    ./build.sh

## Requirements

| Package | Purpose |
|---------|---------|
| squashfs-tools | Extract and rebuild squashfs |
| xorriso | Create bootable ISO |
| binutils | Extract boot record |
| coreutils, util-linux | System utilities |
| rsync | File copy |
| python3 | Script runtime |

## How It Works

1. Mounts the original ISO as loop device
2. Extracts contents (excluding filesystem.squashfs)
3. Extracts the squashfs compressed filesystem
4. Prepares chroot environment with bind mounts
5. Opens interactive shell for modifications
6. Rebuilds squashfs with modifications
7. Generates MD5 checksums
8. Rebuilds bootable ISO with xorriso

## Troubleshooting

| Problem | Solution |
|---------|----------|
| Permission denied | Run with sudo |
| Missing dependencies | sudo apt-get install -f |
| isohdpfx.bin not found | sudo apt install isolinux |
| No space left on device | Ensure 3-4x ISO size free |
| Stuck mounts after crash | sudo umount -l /tmp/debian-iso-remaster-*/mnt |

## Files

| Path | Description |
|------|-------------|
| /usr/bin/debian-iso-remaster | Main script |
| /usr/bin/debian-iso-remaster-exec | Non-interactive chroot helper |
| /usr/share/debian-iso-remaster/install-packages.py | Package list installer |
| /etc/debian-iso-remaster/packages.list.example | Example package list |

## License

GPL-3.0 (C) 2026 ABGnoflesoft
