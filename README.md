# oxidevault-setup

Reproducible build-and-run setup for [OxideVault](https://github.com/rixrix/oxidevault),
an open-source, local-only password manager written in Rust with GPUI that opens
KeePass-compatible KDBX vaults. Pinned to `v0.2.0` (change in `.env`).

> Early development, no independent security audit, unsigned builds.
> Only use the demo vault or a **copy** of a real vault, and keep a separate backup.

## Layout

```
oxidevault-setup/
├── Makefile
├── common.sh            # shared vars (repo, ref, paths)
├── .env.example         # override OXIDEVAULT_REF etc.
├── 01-install/install-deps.sh
├── 02-build/build.sh
├── 03-run/run-demo.sh
├── 03-run/run.sh
├── 04-test/check.sh
├── 04-test/vulkan.sh
└── docker/Dockerfile    # build-only image
```

## Quick start (Ubuntu/Debian or Arch)

```bash
unzip oxidevault-setup.zip && cd oxidevault-setup
make deps     # system libs + Rust stable
make build    # clones repo at v0.2.0, builds dist/oxidevault
make demo     # opens Studio demo vault, password: @dminpw
```

Use your own vault (copy first):

```bash
cp ~/vaults/main.kdbx ~/vaults/main-copy.kdbx
make run ARGS=~/vaults/main-copy.kdbx
```

## Tests

```bash
make check               # fmt + clippy + tests
INTEROP=1 make check     # adds KeePassXC round-trip (needs keepassxc-cli)
```

## Build in Docker (no local toolchain)

```bash
make docker-build        # binary lands in dist/
```
This only compiles the binary. It is a GUI app, so run it on a host with a display.

## Notes

- Upstream status: macOS Apple Silicon is the tested platform. Linux and Windows
  builds are experimental; desktop workflows there are not fully tested.
- Linux needs X11 or Wayland plus Vulkan. On WSL2 use WSLg and run `make vulkan`
  first; if no Vulkan device shows, GPUI will not start.
- Package names in `install-deps.sh` are a best effort. If `cargo build` reports a
  missing `-dev` library, install it and re-run `make build`.
- Rust version: upstream tested with 1.100.1; `rustup update stable` is used.
- Saving keeps one previous copy beside the vault as `<name>.old.kdbx`.
- Upstream is MIT licensed; this wrapper only automates building it.
