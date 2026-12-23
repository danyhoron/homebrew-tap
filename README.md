# Dani Horon's Homebrew tap

| App | Install | Needs |
| --- | --- | --- |
| [Switchyard](https://horon.ro/apps/switchyard/), a browser picker | `brew install --cask danyhoron/tap/switchyard` | macOS 14 |
| [Socot](https://horon.ro/apps/socot/), a calculator scratchpad | `brew install --cask danyhoron/tap/socot` | macOS 13 |

Use the full names. Homebrew then trusts just that app, with no separate `brew trust` step.

Already installed the app by hand? Add `--adopt` to let Homebrew manage that copy.

Both apps update themselves, so `brew upgrade` leaves them alone unless you add `--greedy`.

`brew uninstall --zap` also moves the app's settings to the Trash, and for Socot your
sheets as well.

## Maintenance

A daily workflow reads each app's update feed and commits the new version and checksum.
To run it sooner, use **Run workflow** on the Actions page. To add an app, add its cask to
`Casks/` with a `livecheck` block.
