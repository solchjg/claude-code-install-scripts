# CLAUDE.md

Deployer scripts that turn a machine into a Claude Code development box, with a guide for each platform. What each one does is in `README.md`.

## Rules

- **Never edit the two Raspberry Pi deployers by hand.** Edit `src/raspberry-pi-deployer.sh`, run `bash build.sh`, and commit the source and both outputs. Lines for one board sit between `#@pi4` or `#@pi5` and `#@end`.
- The LXC, Lubuntu and Raspberry Pi deployers share tools (`agentic-update`, `agentic-doctor` and others). A fix in one usually belongs in the others: check each.
- Each published deployer stays a single file that works when downloaded alone.
- Keep the script names. `solchjg/ubuntu-proxmox-vm-install` clones this repository and runs `Claude_Code_Lubuntu_Deployer.sh` by name.
- Each guide is a `.md` and a `.pdf` with the same content: when one changes, regenerate the other.
- The scripts run as root on other people's machines and this repository is public: no secrets on a command line, in a log or in the repository.

## Checks

```bash
bash build.sh --check
for f in *.sh; do bash -n "$f"; done
```

CI (`.github/workflows/check.yml`) runs both. They check the build and the syntax only; a real deploy needs a test machine.
