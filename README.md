# sshpf

A small Dart CLI for managing SSH local port forwards from a single config file.

`sshpf` stores named forwards in `$HOME/.sshpf/config.json` and can activate, deactivate, list, and remove them without manually retyping `ssh -L ...` commands each time.

## Features

- Add named port forward configurations
- Persist configuration in a local JSON file
- Activate and deactivate forwards by name
- List all forwards and whether they are currently active
- Remove stale entries or overwrite existing ones with `--force`
- Optionally start a forward immediately with `--activate`

## Installation

From the project root:

```bash
dart pub get
```

Run the CLI directly:

```bash
dart run bin/sshpf.dart --help
```

Or build a standalone executable:

```bash
dart compile exe bin/sshpf.dart -o sshpf
./sshpf --help
```

## Commands

### add

Create a new port forward configuration.

```bash
sshpf add --name app-db --address 5433 --destination localhost:5432
```

Optional flags:

```bash
sshpf add \
  --name app-db \
  --address 5433 \
  --destination localhost:5432 \
  --activate \
  --force
```

- `--name/-n`: unique name for the forward
- `--address/-a`: local bind address/port value passed to SSH
- `--destination/-d`: destination to forward to, such as `localhost:5432`
- `--activate`: start the SSH tunnel immediately after saving
- `--force/-f`: overwrite an existing config with the same name

### list

Show all saved forwards and whether they are currently active.

```bash
sshpf list
sshpf list --verbose
```

### activate

Start an existing saved forward.

```bash
sshpf activate --name app-db
```

### deactivate

Stop a single forward or all forwards.

```bash
sshpf deactivate --name app-db
sshpf deactivate
```

### remove

Delete a saved configuration.

```bash
sshpf remove --name app-db
```

## Config file

The tool stores forwards in:

```bash
$HOME/.sshpf/config.json
```

Example content:

```json
[
  {
    "name": "app-db",
    "address": "5433:localhost:5433",
    "destination": "localhost:5432"
  }
]
```

## Example workflow

```bash
# create a tunnel for a local database
sshpf add --name app-db --address 5433 --destination localhost:5432 --activate

# confirm it is running
sshpf list --verbose

# stop it later
sshpf deactivate --name app-db
```

## Notes

- This project is intentionally small and focused on local convenience for SSH port forwards.
- The active-state check is based on matching the `ssh` process list for the saved forward values.
- For best results, keep `--destination` as the actual SSH target such as `localhost:5432` or another host/port pair you want to reach through the tunnel.


