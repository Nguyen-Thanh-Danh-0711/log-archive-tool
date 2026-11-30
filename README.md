# Log Archive Tool

This project was built as part of the [roadmap.sh Log Archive Tool project](https://roadmap.sh/projects/log-archive-tool).

A simple Bash CLI tool to archive log directories into compressed `.tar.gz` files.

## Features

- Archive log directories into `.tar.gz` files.
- Automatically generate archive filenames using the current date and time.
- Verify archive creation.
- Install the tool to `~/.local/bin`.
- Uninstall the tool using the provided uninstall script.

## Installation

Clone the repository:

```bash
git clone https://github.com/Nguyen-Thanh-Danh-0711/log-archive-tool.git
cd log-archive-tool
```

Run the installation script:

```bash
bash install.sh
```

If `~/.local/bin` is added to your PATH for the first time, reload your shell configuration:

```bash
source ~/.bashrc
```

## Usage

Run the tool by providing a log directory:

```bash
log-archive /path/to/log-directory
```

Example:

```bash
log-archive ~/test-logs
```

The tool creates a compressed archive in the current working directory.

Archive filename format:

```text
log-archive_YYYYMMDD_HHMMSS.tar.gz
```

## Example Output

```text
$ log-archive ~/test-logs

tar: Removing leading `/' from member names
home/admin07/test-logs/
home/admin07/test-logs/app.log
home/admin07/test-logs/error.log
log-archive_20261130_074553.tar.gz
```

## Uninstallation

Run the uninstall script from the project directory:

```bash
bash uninstall.sh
```
