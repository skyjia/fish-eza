![fish-eza logo](./assets/logo.png)

# fish-eza

## Installation

Install with [fisher](https://github.com/jorgebucaran/fisher):

```fish
fisher install givensuman/fish-eza
```

## Usage

In interactive shells, `ls` is replaced with `eza`. Use `rls` to run the original `ls`. Scripts and other non-interactive shells are not affected.

| Command | Runs | Description |
| --- | --- | --- |
| `la` | `eza -lbhHigUmuSa` | List all with details |
| `lx` | `eza -lbhHigUmuSa@` | List all, with extended file attributes |
| `l` | `eza --git-ignore` | List files, respecting `.gitignore` |
| `ll` | `eza --all --header --long` | Long listing with all files and a header |
| `llm` | `eza --all --header --long --sort=modified` | Long listing sorted by modification time |
| `lt` | `eza --tree --level=2` | Tree view, two levels deep |
| `tree` | `eza --tree` | Full tree view |

Every command also uses `eza_params`.

## Configuration

| Variable | Description | Default |
| --- | --- | --- |
| `eza_params` | Options for every `eza` call | `--git --icons --group --group-directories-first --time-style=long-iso --color-scale=all` |
| `eza_run_on_cd` | Lists the directory after each `cd` when set to any value | unset |

## Requirements

Just requires [eza](https://github.com/eza-community/eza)!

## Acknowledgement

This was a port of [z-shell/zsh-eza](https://github.com/z-shell/zsh-eza).

## License

[MIT](./LICENSE)
