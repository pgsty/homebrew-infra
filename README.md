# PGSTY Infra

[中文说明](README.zh.md) · [PGSTY](https://pgsty.com)

Homebrew formulae for PGSTY and infrastructure software. Each formula pins
native upstream binaries and SHA-256 checksums. Most support Apple Silicon and
Intel macOS, plus arm64 and x86_64 Linux. Platform limits are listed below.

## Install

The source repository follows Homebrew's naming convention as
[`pgsty/homebrew-infra`](https://github.com/pgsty/homebrew-infra), so the tap
can be added with its short name:

```bash
brew tap pgsty/infra

brew install pgsty/infra/silo pgsty/infra/silo-console pgsty/infra/kes pgsty/infra/mcli
brew install pgsty/infra/pig pgsty/infra/pgext
brew install pgsty/infra/alertmanager
brew install pgsty/infra/pgschema
```

Use fully qualified names for formulas that collide with Homebrew Core. In
particular, `pgsty/infra/pig` is the PGSTY PostgreSQL CLI, while Core's `pig` is
Apache Pig.

The `agentsview` release binaries require macOS 26 (Tahoe) or later on both
Apple Silicon and Intel Macs.

Existing `pgsty/tap` installations keep working through GitHub's repository
redirect. New installations and documentation use `pgsty/infra` as the
canonical tap name.

## PGSTY software

| Formula | Installed command | Purpose | Release source |
|:--|:--|:--|:--|
| `silo` | `silo` | S3-compatible object storage server | [`pgsty/silo`](https://github.com/pgsty/silo/releases) |
| `silo-console` | `silo-console` | Administrative web console | [`pgsty/silo-console`](https://github.com/pgsty/silo-console/releases) |
| `kes` | `kes` | Key encryption service for Silo | [`pgsty/kes`](https://github.com/pgsty/kes/releases) |
| `mcli` | `mcli` | Silo/S3 command-line client | [`pgsty/mc`](https://github.com/pgsty/mc/releases) |
| `pig` | `pig` | PostgreSQL extension package manager and CLI | [`pgsty/pig`](https://github.com/pgsty/pig/releases) |
| `pgext` | `pgext` | PostgreSQL extension builder and catalog CLI | [`pgsty/pgext`](https://github.com/pgsty/pgext/releases) |
| `barn` | `barn` | Native QEMU runtime for Pigsty development VMs; start with `barn up`, connect with `barn ssh` | [`pgsty/barn`](https://github.com/pgsty/barn/releases) |
| `sow` | `sow` | Local RPM/DEB repository manager | [`pgsty/sow`](https://github.com/pgsty/sow/releases) |
| `pg-exporter` | `pg_exporter` | PostgreSQL/PgBouncer Prometheus exporter | [`pgsty/pg_exporter`](https://github.com/pgsty/pg_exporter/releases) |

The `pgsty/mc` client is packaged as `mcli`; both the formula and installed
command use that name.

`pgext` can preview Linux package repositories on macOS. Extension package
builds require a supported Linux builder, and the local catalog server requires
PostgreSQL configured through `PGURL`.

Install Barn's prebuilt release:

```bash
brew install pgsty/infra/barn
```

Homebrew installs the Barn CLI, its matching hosts helper, and QEMU. Go is not
required. Barn's stable releases include the signed, notarized native `Barn.app`
on Apple Silicon. Homebrew installs it into the formula's private `libexec` directory,
so `barn mac` discovers the matching runner automatically. macOS guests
require Apple Silicon and macOS 27 or later; Linux guests use QEMU.

The scheduled updater follows Barn's stable releases and refreshes all four
platform assets and checksums together. Drafts and prereleases are excluded.

## Additional infrastructure software

These projects come from the [`pgsty/infra-pkg`](https://github.com/pgsty/infra-pkg)
catalog. All support arm64 and x86_64 Linux. On macOS, `rustfs` and `vector`
require Apple Silicon. `vip-manager` is Linux-only.

| Formula | Installed command(s) | Purpose |
|:--|:--|:--|
| `agentsview` | `agentsview` | Inspect AI coding-agent sessions and costs |
| `alertmanager` | `alertmanager`, `amtool` | Prometheus alert routing and management |
| `blackbox-exporter` | `blackbox_exporter` | HTTP, DNS, TCP, ICMP, and gRPC probing |
| `headscale` | `headscale` | Self-hosted Tailscale control server |
| `kafka-exporter` | `kafka_exporter` | Kafka Prometheus metrics exporter |
| `loki-canary` | `loki-canary` | End-to-end Loki availability validator |
| `mongodb-exporter` | `mongodb_exporter` | MongoDB Prometheus metrics exporter |
| `mtail` | `mtail` | Extract metrics from application logs |
| `mysqld-exporter` | `mysqld_exporter` | MySQL Prometheus metrics exporter |
| `nginx-exporter` | `nginx_exporter` | NGINX Prometheus metrics exporter |
| `pg-timetable` | `pg_timetable` | PostgreSQL job scheduler |
| `pgbackrest-exporter` | `pgbackrest_exporter` | pgBackRest Prometheus metrics exporter |
| `pgbot` | `pgbot` | PostgreSQL diagnostics and baseline comparisons |
| `pggo` | `pggo` | PostgreSQL CLI with JSON output for scripts and agents |
| `pgschema` | `pgschema` | Declarative PostgreSQL schema migration |
| `pgterm` | `pgterm` | PostgreSQL terminal workspace; includes the `pgbot` dependency |
| `pushgateway` | `pushgateway` | Prometheus gateway for short-lived jobs |
| `redis-exporter` | `redis_exporter` | Redis Prometheus metrics exporter |
| `rustfs` | `rustfs` | Distributed S3-compatible object storage |
| `sabiql` | `sabiql` | Terminal PostgreSQL client |
| `sql-studio` | `sql-studio` | Multi-database terminal SQL explorer |
| `stalwart` | `stalwart` | Mail and collaboration server |
| `tigerbeetle` | `tigerbeetle` | Financial transactions database |
| `tigerfs` | `tigerfs` | Mount PostgreSQL databases as filesystems |
| `vector` | `vector` | Collect, transform, and route logs, metrics, and traces |
| `victoria-metrics-cluster` | `vminsert`, `vmselect`, `vmstorage` | VictoriaMetrics cluster nodes |
| `victoria-traces` | `victoria-traces` | OpenTelemetry tracing backend |
| `vip-manager` | `vip-manager` | Manage a virtual IP based on leader state in etcd, Consul, or Patroni |
| `vlutils` | `vlagent`, `vlogscli` | Forward logs to VictoriaLogs and run interactive queries |
| `vmutils` | `vmagent`, `vmalert`, `vmalert-tool`, `vmauth`, `vmbackup`, `vmctl`, `vmrestore` | VictoriaMetrics monitoring, migration, and backup tools |
| `zfs-exporter` | `zfs_exporter` | ZFS Prometheus metrics exporter |

TigerFS mounts use NFS on macOS. Linux mounts need access to `/dev/fuse` and
the system FUSE 3 mount helper. Installation does not mount a database.
Run `tigerfs mount --help` for connection options and `--read-only`.

See [CANDIDATES.md](CANDIDATES.md) for the admission rules, equivalent Core
formula names, and projects deferred because of incomplete macOS architecture
coverage or extra kernel/runtime requirements.

## Common operations

```bash
brew update
brew upgrade pgsty/infra/pig pgsty/infra/silo pgsty/infra/alertmanager
brew uninstall pgsty/infra/alertmanager
brew untap pgsty/infra
```

Silo includes an optional Homebrew service:

```bash
brew services start pgsty/infra/silo
brew services stop pgsty/infra/silo
```

Set production credentials before starting Silo. Run
`brew info pgsty/infra/silo` for its data path and service notes.

## Release integrity and updates

- Release formulae pin one GitHub Release asset and SHA-256 for each supported OS/CPU pair.
- The release updater ignores drafts and prereleases for every formula.
- A source-only GitHub Release with no binary assets is skipped with a warning;
  a partially populated binary Release still blocks that Formula update.
- When releases change, the scheduled updater publishes the verified formulae
  to `automation/formula-updates` and opens or refreshes a pull request.
  If GitHub policy blocks PR creation, the run summary links to the comparison
  page where a maintainer can open the PR. Branch tests still run.
- Homebrew CI explicitly runs `style`, cross-platform `readall`, and `audit`
  against `pgsty/infra` on every push. Pull requests and automated update
  branches also install and test each formula on the runners it supports.

See [CONTRIBUTING.md](CONTRIBUTING.md) for the maintenance workflow and
[SECURITY.md](SECURITY.md) for reporting integrity or security issues.

## Local validation

```bash
brew tap pgsty/infra /absolute/path/to/homebrew-infra
./scripts/check.sh
```

This checks Ruby syntax, updater invariants, current release metadata, Homebrew
style, and strict online formula audits.
