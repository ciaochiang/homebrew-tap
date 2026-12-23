# Homebrew tap for Detritus

```sh
brew install ciaochiang/tap/detritus
```

`detritus` frees up space developer tools leave behind, with the [Detritus](https://detritusapp.com) app's rules:
never your code, never what you keep in the app, never what an app is using.

```sh
detritus scan                      # how much can go safely, by app
detritus list [--app NAME]         # every item: its size and whether it can go
detritus clean [--dry-run] [--yes] # delete what can go safely (asks first)
```

Each command takes `--json`. `det` is the same tool, shorter to type: `det scan`. Update with `brew upgrade detritus`.

The formula is updated by each Detritus release; changes made here by hand are overwritten.
