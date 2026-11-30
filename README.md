# LiveMedia48-Template
Official repository template for Live Media 48 projects

## Live Media clone banner

To display the Live Media banner immediately before Git's normal clone progress when cloning any repository owned by `LiveMedia48`, install the optional shell integration once:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/LiveMedia48/LiveMedia48-Template/main/scripts/install-live-media-clone-banner.sh)
```

Then run the usual command:

```bash
git clone https://github.com/LiveMedia48/REPOSITORY.git
```

The banner appears only for `git clone` commands targeting `github.com/LiveMedia48/`. Other Git commands and clones from other owners are unchanged. The installer adds a small function to the current user's Bash or Zsh startup file; it does not execute repository code. Uninstall by removing the marked source line from `~/.bashrc` or `~/.zshrc` and deleting `~/.config/live-media48/`.

**Note:** GitHub does not execute scripts during an ordinary `git clone`. Each person must explicitly run the installer once to enable this behavior.
