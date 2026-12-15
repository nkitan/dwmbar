# dwmbar

An efficient and highly customisable program to set the dwm bar. It runs a
set of small per-module scripts every 5 seconds and writes the combined
status line with `xsetroot -name`.

## Features

- Modular status segments in `modules/`: battery, clock, cpu, memory,
  network, temp, update, upt (uptime) and volume are wired into the default
  status line; `kernel` and `volume_simple` are also provided but not used
  by `scripts/dwmbar.sh` as shipped (add them to the loop to show them).
- Refreshes the bar every 5 seconds; the update count is refreshed only
  every 2 hours (see below) to avoid running `checkupdates` constantly.
- Finds its modules relative to its own location, so the clone can live
  anywhere.

## Quick start

```bash
git clone https://github.com/nkitan/dwmbar
cd dwmbar
chmod +x scripts/dwmbar.sh
```

Include it in your `.xinitrc` so it starts with your X session:

```bash
# ~/.xinitrc
/path/to/clone/dwmbar/scripts/dwmbar.sh &
exec dwm
```

> Note: the updates module needs a text file to store the update count.
> `dwmbar.sh` maintains it at `~/cache/dwmupdates.txt` (created
> automatically) so the check is not run every 5 seconds, which would be
> very resource intensive. Edit `modules/update` if you want a different
> location.

## Usage

Run `scripts/dwmbar.sh` (see Quick start) — it loops in the background,
collecting each module's output and setting the dwm status bar via
`xsetroot -name`. To change what a segment shows, edit the corresponding
file in `modules/`.

## Project structure

```
scripts/
└── dwmbar.sh        # Main loop: runs modules every 5s, sets the bar with xsetroot
modules/
├── battery          # /sys/class/power_supply battery status + capacity
├── clock            # Current date/time
├── cpu              # CPU usage
├── kernel           # Kernel version (not wired into dwmbar.sh by default)
├── memory           # Memory usage
├── network          # Reachability probe (pings 1.1.1.1 by default)
├── temp             # Temperature
├── update           # Pending update count (cached in ~/cache/dwmupdates.txt)
├── upt              # Uptime
├── volume           # Volume
└── volume_simple    # Simpler volume readout (not wired in by default)
```

## Development

```bash
for f in scripts/dwmbar.sh modules/*; do bash -n "$f" || exit 1; done
./modules/clock ./modules/upt ./modules/kernel   # smoke-test a few modules
```

(Note: `bash -n` with several files only checks the first one, hence the
loop.)

## License

MIT — see [LICENSE](LICENSE).
