# ToAlign-B

ToAlign-B is a customized Windows remote-assistance client for use by our own
customers. It is derived from the open-source [RustDesk](https://github.com/rustdesk/rustdesk)
1.5.5 project (AGPL-3.0-only). We publish the modified source so customers and
the public can verify, rebuild and redistribute it under the AGPL.

## Relationship to upstream RustDesk

- This repository is a GitHub fork of `rustdesk/rustdesk`; the RustDesk project
  is the original upstream and is not our affiliate or endorser.
- We retain the upstream AGPL license and copyright notices. Our modifications
  are released under the same AGPL-3.0 license.
- The compiled ToAlign-B client keeps the upstream copyright and license notices.
  The application is renamed to ToAlign for our own service; we do not claim to
  be the original RustDesk authors.

## What the modified Windows client does

- Connects to our self-hosted RustDesk-compatible rendezvous/relay server so a
  support agent can remotely assist the customer.
- **Controlled-side-only mode:** `is_incoming_only()` returns true for the
  `ToAlign-B` executable. The normal ID entry panel for controlling another
  machine is not shown and outbound remote-control connections are rejected.
- Defaults to English on any Windows display language. The installer writes
  `lang = 'en'` in the per-user local config. The Dart UI translation layer also
  forces English for ToAlign-B.
- ToAlign-branded desktop UI (teal/navy theme, brand banner, rewritten labels).
- Software codec build (`--features flutter`, without `hwcodec`/`vram`) and no
  optional virtual-display driver, reducing download size. Core screen
  viewing/control, session dialogs, clipboard and file transfer code remain.
- The Inno Setup installer installs for the current user under
  `%LOCALAPPDATA%\Programs\ToAlign-B`, creates shortcuts/uninstaller, and runs
  `packaging/configure-toalign.ps1` to configure the user's connection settings.

This public repository and its release artifacts cover **ToAlign-B only**.
Internal ToAlign-A licensing tooling and private keys are not part of this
public project or its releases.

## Release artifacts

[GitHub Releases](https://github.com/toalign-support/toalign/releases) will
contain the signed Windows x64 installer
`ToAlign-B-Setup-<version>.exe` and a SHA-256 checksum file. While the
SignPath Foundation application is pending, a clearly marked unsigned build may
be provided for testing. Only artifacts produced by this project are signed;
we never sign third-party binaries.

## Reproducing the build

The release lineage starts from RustDesk tag `1.5.5` (upstream commit
`c8fcee54fa301850cbe22190e0c2dc38ba4f67bf`). The fork commit contains all source
modifications. The `vendor/` directory holds the open-source crates pinned by
`Cargo.toml`/`Cargo.lock` for offline reproducible builds.

- Rust toolchain: 1.75.0, target `x86_64-pc-windows-msvc`
- Flutter: 3.24.5 (Dart 3.5.4)
- Windows x64 build host with Visual Studio C++ build tools, LLVM, and the
  native libraries selected by `vcpkg.json`
- Build the lite Rust runtime:
  `cargo build --locked --features "flutter" --lib --release`
- Build the Flutter desktop bundle in `flutter/`:
  `flutter pub get` then `flutter build windows --release --suppress-analytics`
- Copy the Flutter release output, supplying `librustdesk.dll` from the Rust
  build, and compile `packaging/ToAlign-B.iss` with Inno Setup 6.

The details of our local reproducible build are documented in this repository
and in the release notes. The release artifacts are built only from this
project's own source tree and build scripts.

## License and security

The project is licensed under AGPL-3.0-only; see [LICENCE](LICENCE). Third-party
components remain under their respective licenses. The Windows package includes
the license and NOTICE files. For a security report, please open a private
security advisory on this repository rather than a public issue with exploit
details.

## Code signing

We are applying to SignPath Foundation's free open-source code-signing program.
The signing policy is in [docs/CODE_SIGNING.md](docs/CODE_SIGNING.md). No
private signing key is stored in this repository: SignPath signs approved
artifacts from our GitHub Actions workflow.
