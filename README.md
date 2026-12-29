# .config

## Install on macOS

Install [Homebrew](https://brew.sh/) and follow its shell setup instructions.
With GitHub SSH access configured, run:

```sh
brew install git mise
git clone git@github.com:cross-ts/.config.git ~/.config
cd ~/.config
```

The default `env = ["home"]` in `mise/miserc.toml` loads both
`homebrew/Brewfile` and `homebrew/Brewfile.home`. On a work Mac, change
that line to `env = ["work"]` before bootstrapping and keep the edit
uncommitted. The work environment loads only `homebrew/Brewfile`.
Switching environments leaves installed applications in place.

```sh
mise bootstrap
exec zsh -l
```

Edit `~/.config/git/user` and run `mise run macos:profile` to open the
configuration profile for installation in System Settings.

## Maintenance

Run `mise bootstrap` from `~/.config` to install missing dependencies and
apply the configuration. Avoid running `brew bundle cleanup --force` against
one Brewfile because it can remove packages from the other.

To update installed packages and Zsh plugins:

```sh
brew upgrade
mise run upgrade
mise bootstrap repos update
```

Declare shared Python libraries in [pyproject.toml](mise/packages/pyproject.toml).
`mise run upgrade` updates global tools and Python dependencies.
Commit `mise/mise.lock`, `mise/locks/` and `mise/packages/uv.lock` together.
