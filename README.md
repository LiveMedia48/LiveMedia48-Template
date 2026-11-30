# LiveMedia48-Template
Official repository template for Live Media 48 projects

## LiveMedia48 clone banner (optional)

In Zsh, run these commands from the cloned repository:

```bash
bash install.sh
source ~/.zshrc
```

After installation, use normal Git commands. For example:

```bash
git clone https://github.com/LiveMedia48/Free-Ai-Toolkit.git
```

The Kali-style FIGlet banner appears only for GitHub clone URLs under the `LiveMedia48` account. Other Git commands and other repositories are unchanged. The installer adds a user-level Zsh configuration and stores its files under `~/.local/share/livemedia48-clone-banner`. The Standard font is bundled; no `figlet` package is required. To uninstall, remove the marked block from `~/.zshrc` and delete that data directory.