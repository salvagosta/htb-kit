# Changelog

## 0.3 - 2026-12-31

### Added

- `vpncheck`: checks if the Hack The Box VPN is on by looking for the `tun0` interface. Exit code 0 if it is on, 1 if it is off.
- README: `vpncheck` usage and known limits.

## 0.2 - 2026-12-31

### Added

- `scanbox`: TCP scan of a machine with `nmap` (`-sV -sC -Pn`), saved in the `nmap` folder of the machine.
- Stops if the machine name is empty or if the machine folder does not exist.
- First test with bats (`scanbox.bats`): exit code 1 if the name is empty.
- README: `scanbox` usage and known limits, how to run the tests.

## 0.1 - 2026-12-23

### Added

- `newbox`: creates the working folder for a new machine, with `nmap`, `loot`, `exploit` and `note.md`.
- Checks on the number of arguments and on the IP format.
- Stops if the machine folder already exists.
- README with usage and known limits.
