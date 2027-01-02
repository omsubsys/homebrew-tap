# omsubsys Homebrew tap

Installs [omsubsys](https://github.com/omsubsys/omsubsys), which runs Omarchy Linux apps in their own macOS windows. You need an Apple silicon Mac with macOS 14.4 or later.

## Install

```sh
brew install --cask omsubsys/tap/omsubsys
```

If you already put `omsubsys.app` in Applications by hand, quit it and move it to the Trash first. Your saved machines, VMs and SSH keys are stored elsewhere and are kept.

## First launch

The app is not notarized by Apple, so macOS blocks it the first time:

1. Open `omsubsys` from Applications, and close the warning.
2. Open System Settings → Privacy & Security.
3. Choose **Open Anyway** next to the message about omsubsys, then confirm.

macOS may ask again after an upgrade.

## Upgrade

Quit omsubsys, then:

```sh
brew update
brew upgrade --cask omsubsys
```

## Uninstall

Quit omsubsys, then:

```sh
brew uninstall --cask omsubsys
```

This removes the app only. These stay, even with `--zap`:

- `~/Library/Application Support/omarchy-launchpad` — saved machines, VM disks, the VM runtime and remote app launchers
- `~/Library/Preferences/dev.app-omarchy-launchpad.omarchy-launchpad.plist` — preferences
- `~/.ssh/seams-vm` — SSH keys and known hosts for local VMs

## How the cask is updated

[Update cask](.github/workflows/update.yml) runs every six hours, and can be run by hand from the Actions tab. It takes the latest stable release, checks the downloaded disk image against the release's `SHA256SUMS`, runs omsubsys's `scripts/make-cask`, tests the result on a Mac and then commits it. It refuses older versions.

It can change only the `version` and `sha256` lines. To change anything else, open a pull request here that edits `Casks/omsubsys.rb`, and make the same change to `scripts/make-cask` in omsubsys.

The update runs the `make-cask` in the release's tag, and main's only if the tag has none. So the same change has to be in the tag being released. If it is not, that release's update fails and publishes nothing. Then open a pull request here that sets `version` and `sha256` by hand, taking the checksum from the downloaded disk image and checking it against the release's `SHA256SUMS`.

GitHub turns off scheduled workflows in a repository with no activity for 60 days. If that happens, enable it again in the Actions tab.
