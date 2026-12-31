# htb-kit

Small Bash tools I write while studying on Hack The Box.

## newbox

Prepares the working folder for a new machine.

### Usage

```bash
bash newbox.sh <name> <IP>
```

Example:

```bash
bash newbox.sh blue 10.10.10.40
```

### What it does

1. Checks that it received two arguments and that the second looks like an IPv4 address.
2. Stops if the machine folder already exists, so nothing gets overwritten.
3. Creates this structure:

```
~/htb-machines/blue/
├── nmap/
├── loot/
├── exploit/
└── note.md
```

4. Writes the machine name and IP in `note.md`.
5. Tries to add the machine to `/etc/hosts`.

### Known limits

- Writing to `/etc/hosts` needs root permissions, which the script does not handle yet.
- The IP check only looks at the format: `999.999.999.999` is accepted.

## scanbox

Runs an `nmap` scan on a machine created with `newbox` and saves the result in its folder. It needs `nmap` installed.

### Usage

```bash
bash scanbox.sh
```

The script asks for the machine name. Example:

```
Insert machine name:
blue
```

### What it does

1. Stops if the name is empty.
2. Stops if `~/htb-machines/<name>` does not exist: create it with `newbox` first.
3. Reads the IP from the `note.md` of the machine.
4. Runs a TCP scan with `nmap <IP> -sV -sC -Pn`:
   - `-sV` looks for the version of each service.
   - `-sC` runs the default nmap scripts.
   - `-Pn` skips the ping check, because some machines do not answer to ping.
5. Saves the output in the `nmap` folder, for example `~/htb-machines/blue/nmap/blue_scan`.

### Known limits

- TCP only. UDP is slow and needs root permissions, so it will be a separate option in a future version.
- It scans the 1000 most common TCP ports (the nmap default), not all of them.
- A new scan of the same machine overwrites the previous one.

## Tests

The tests use [bats](https://github.com/bats-core/bats-core). Run them from the folder of the repository:

```bash
bats scanbox.bats
```

For now there is one test: `scanbox` exits with code 1 if the name is empty.

## Legal

Only for Hack The Box and machines I am authorized to test.
