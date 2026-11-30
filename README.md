# LiveMedia48-Template
Official repository template for Live Media 48 projects

## Clone any LiveMedia48 project with the banner

Run this one-shot command, replacing `REPOSITORY` with the project name:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/LiveMedia48/LiveMedia48-Template/main/clone-live-media.sh) https://github.com/LiveMedia48/REPOSITORY.git
```

The Live Media banner appears first, followed immediately by Git's real clone progress. This works in Bash on Kali Linux and Termux. It does not install anything, edit `.bashrc` or `.zshrc`, or change system settings. It only runs the requested `git clone`.

You can also download this file and run it locally:

```bash
bash clone-live-media.sh https://github.com/LiveMedia48/REPOSITORY.git
```

