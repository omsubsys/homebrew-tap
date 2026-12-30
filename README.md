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

- `~/Library/Application Support/omarchy-launchpad` — saved machines and VM disks
- `~/.ssh/seams-vm` — SSH keys and known hosts for local VMs

## How the cask is updated

[Update cask](.github/workflows/update.yml) runs every six hours, and can be run by hand from the Actions tab. It takes the latest stable release, checks the downloaded disk image against the release's `SHA256SUMS`, writes the cask with omsubsys's `scripts/make-cask`, tests it on a Mac and then commits it. It refuses older versions. `Casks/omsubsys.rb` is generated, so change `make-cask` rather than the cask.

GitHub turns off scheduled workflows in a repository with no activity for 60 days. If that happens, enable it again in the Actions tab.
