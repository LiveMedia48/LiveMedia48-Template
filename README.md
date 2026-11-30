# LiveMedia48-Template
Official repository template for Live Media 48 projects

## Clone any LiveMedia48 project with the banner

Run this one-shot command, replacing `REPOSITORY` with the project name:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/LiveMedia48/LiveMedia48-Template/main/clone-live-media.sh) https://github.com/LiveMedia48/REPOSITORY.git
```

The banner uses the same FIGlet Standard font artwork as the Kali Linux startup banner. The font file is fetched automatically from this repository; users do not need to install `figlet` or any package. It works in Bash on Kali Linux and Termux, does not edit `.bashrc` or `.zshrc`, and then runs Git's real `git clone`.

You can also download this file and run it locally:

```bash
bash clone-live-media.sh https://github.com/LiveMedia48/REPOSITORY.git
```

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
