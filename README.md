# .config

## Install on macOS

Install [Homebrew](https://brew.sh/) and follow its shell setup instructions.
With GitHub SSH access configured, run:

```sh
brew install git mise
git clone git@github.com:cross-ts/.config.git ~/.config
cd ~/.config
mise bootstrap
exec zsh -l
```

Edit `~/.config/git/user` and run `mise run macos:profile` to open the
configuration profile for installation in System Settings.

## Maintenance

Run `mise bootstrap` from `~/.config` to install missing dependencies and
apply the configuration. To update installed packages and Zsh plugins:

```sh
brew upgrade
mise upgrade
mise bootstrap repos update
```
