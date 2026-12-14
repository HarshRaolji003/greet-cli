# greet

A small command-line tool that greets you.

## Install

With Go:

    go install github.com/yourusername/greet@latest

Or download a file from the Releases page.

## Usage

    greet --name Sam --times 3

| Flag | Default | Description |
|---|---|---|
| `--name` | `World` | Who to greet |
| `--times` | `1` | Number of greetings |
| `--version` | | Print version and exit |

## Development

    go run . --name Sam