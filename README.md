# DockerSweep

[![CI](https://github.com/marcel-breuer/docker-sweep/actions/workflows/ci.yml/badge.svg)](https://github.com/marcel-breuer/docker-sweep/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/marcel-breuer/docker-sweep)](https://github.com/marcel-breuer/docker-sweep/releases)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

A native macOS menu bar app that shows how much disk space Docker uses and helps you remove what is no longer needed.

Automatic cleanup is off by default, and volumes are never included unless you enable them. DockerSweep does not stop running containers or run `docker compose down`, and it sends no telemetry.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/images/dashboard-dark.png">
    <img src="docs/images/dashboard-light.png" width="440" alt="DockerSweep window showing 22.84 GB of Docker storage in use, 11.01 GB reclaimable, free Mac disk space, and buttons to scan or clean up">
  </picture>
</p>

The screenshots show sample data.

## Features

- Docker storage, reclaimable space, and free Mac disk space in the menu bar
- Separate figures for Docker usage and the size of Docker Desktop's disk image
- Cleanup preview that lists every unused resource and checks it again before removal
- Separate cleanup of stopped containers, networks, images, build cache, and volumes
- Optional automatic cleanup with a storage threshold, cooldown, and minimum resource age
- Optional notifications when disk space runs low
- Local cleanup history and rotated logs

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/images/cleanup-preview-dark.png">
    <img src="docs/images/cleanup-preview-light.png" width="420" alt="Cleanup preview listing unused images, containers, and networks with size and age. A two-day-old container and a protected volume cannot be selected">
  </picture>
</p>

## Installation

```sh
brew install --cask marcel-breuer/tap/dockersweep
```

You can also download a ZIP from the [releases page](https://github.com/marcel-breuer/docker-sweep/releases). Verify its SHA-256 checksum before you open it.

> [!NOTE]
> Older releases may be unsigned, in which case macOS warns you on first launch. The current release workflow signs and notarizes every new release.

### Requirements

- macOS 13 Ventura or newer
- Docker Desktop or a compatible local Docker Engine with the Docker CLI
- Apple silicon for the current release (0.1.6). The source also builds for Intel Macs, and future releases will be universal.

Administrator privileges are not required.

## Cleanup defaults

| Resource or action | Default |
| --- | --- |
| Build cache | Included, at least 7 days old |
| Dangling images | Included |
| Stopped containers | Included, at least 7 days old |
| Networks | Included, at least 7 days old |
| Volumes | **Excluded** |
| Automatic scans | On |
| Automatic cleanup | Off |
| Low-storage alerts and low-storage cleanup | Off, enabled separately |
| Start at login | Off |

Automatic cleanup runs only when you have enabled it, the storage threshold is exceeded, and the cooldown has passed.

> [!WARNING]
> Cleanup cannot be undone. Volumes can contain databases and uploads, so DockerSweep asks for confirmation before it removes any.

To protect a resource, give it the label `keep` or `docker-sweep.keep=true`.

## Privacy

Docker metadata, settings, history, and logs stay on your Mac. DockerSweep does not read volume contents, container environment variables, project files, or credentials. Details are in [PRIVACY.md](PRIVACY.md).

## Development

You need a Mac with Xcode. The app uses Swift, SwiftUI, and the Docker CLI.

```sh
swift build
swift test
./scripts/package-release.sh 0.1.0
```

The last command creates an ad-hoc signed app and a universal ZIP with its checksum in `dist/`. macOS may warn when you open a local build.

## Contributing

Bug reports, tests, and pull requests are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) for the workflow and release process. Report vulnerabilities as described in [SECURITY.md](SECURITY.md).

## License

[MIT](LICENSE)

DockerSweep is not affiliated with Docker, Inc.
