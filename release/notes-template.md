## What's new in TruckCraft $version

$changes

## Compatibility

TruckCraft edits local Euro Truck Simulator 2 and American Truck Simulator saves. Close the game and back up your profile before editing.

## Downloads

**Windows x64** — We recommend [installing TruckCraft from the Microsoft Store](https://apps.microsoft.com/detail/9PPM7DTN44LM). The Store handles updates for you. You can also download the portable EXE in the **Assets** section below. [Code signing policy]($repository#code-signing-policy)

The **MSIX** attached to the GitHub release is the unsigned Store submission package. Windows cannot install it directly through the standard installer.

| Platform | Download | How to use it |
| --- | --- | --- |
| Windows x64 **(recommended)** | [**Microsoft Store**](https://apps.microsoft.com/detail/9PPM7DTN44LM) | Install TruckCraft and open it from the Start menu. |
| Windows x64 (portable) | `TruckCraft.exe` | Run the file directly. No installation required. |
| Windows x64 (unsigned package) | `TruckCraft-${version}-x64.msix` | For package inspection only. |
| Fedora and Fedora-based distributions (x86-64) | `TruckCraft.rpm` | Install with `sudo dnf install ./TruckCraft.rpm`. |
| Ubuntu, Debian, and their derivatives (x86-64) | `TruckCraft.deb` | Install with `sudo apt install ./TruckCraft.deb`. |
| Arch Linux and CachyOS (x86-64) | `TruckCraft.pkg.tar.zst` | Install with `sudo pacman -U ./TruckCraft.pkg.tar.zst`. |
| Linux with Flatpak (x86-64, experimental) | `TruckCraft.flatpak` | Install with `flatpak install --user ./TruckCraft.flatpak`. |
| Portable Linux (x86-64) | `TruckCraft.AppImage` | Make it executable with `chmod +x TruckCraft.AppImage`, then run `./TruckCraft.AppImage`. |

The Linux packages are checked on Fedora 45, Ubuntu 26.04, Arch Linux, and CachyOS. Other distributions need compatible system libraries.

The AppImage targets Ubuntu 26.04 and compatible x86-64 distributions. It uses
the host’s GTK 3 and graphics libraries. If FUSE is unavailable, run
`./TruckCraft.AppImage --appimage-extract-and-run`. [AppImage FUSE help](https://docs.appimage.org/user-guide/troubleshooting/fuse.html)

- **Bazzite 45 (container-tested).** Use `TruckCraft.AppImage` for a portable launch. The AppImage in extract-and-run mode and the RPM installed with DNF both passed save discovery, editing, and recovery checks with synthetic native and Proton saves. For the RPM, use a Fedora 45 Distrobox to avoid layering packages on the host. Installing with `rpm-ostree` on a booted Bazzite system remains untested and requires a reboot. [Bazzite’s AppImage guide](https://docs.bazzite.gg/Installing_and_Managing_Software/AppImage/) · [Bazzite’s RPM guide](https://docs.bazzite.gg/Installing_and_Managing_Software/rpm-ostree/)
- **SteamOS (experimental).** In Desktop Mode, use the Flatpak download and run the install command in Konsole. The bundle passed automated Linux sandbox tests. Testing on SteamOS and Steam Deck hardware is still pending. [Valve’s SteamOS desktop FAQ](https://help.steampowered.com/en/faqs/view/671A-4453-E8D2-323C)
- **macOS** has an opt-in universal CI test build with automated smoke tests on Apple Silicon and Intel. Hands-on testing on a Mac is still pending. [macOS test builds]($repository/actions/workflows/package-check.yml)

For help with save discovery, backups, and recovery, see the [TruckCraft README]($repository#start-using-truckcraft).
