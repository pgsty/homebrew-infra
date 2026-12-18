# Infra package admission

This file records the assessment of the `pgsty/infra-pkg` catalog for Homebrew
distribution.

## Admission contract

A new Formula is admitted when all of these are true:

1. Upstream publishes a stable, immutable release.
2. The same release has native Darwin and Linux binaries for arm64 and amd64
   by default. The three exceptions below declare a smaller set of platforms.
3. Every selected asset can be pinned by SHA-256.
4. Homebrew Core does not already package the same project under the same or an
   equivalent name.
5. The binary can be installed and tested without an undisclosed kernel,
   privileged host, or proprietary runtime dependency.

The updater skips Releases with no binary assets, then fails the whole Formula
update if the selected Release is missing any declared platform asset.
A source archive that could theoretically be cross-compiled is not equivalent
to a published native binary.

The updater initially skipped `pgbackrest-exporter` v0.25.0 because the
release had no attachments. The tap now includes v0.25.0 with all four
native archives.

A universal macOS archive may serve both Darwin architectures. TigerBeetle's
archive was checked for native arm64 and x86_64 executables; both formula
branches pin the same URL and SHA-256. Linux still requires separate assets.

## Platform exceptions

The 2026-12-12 intake adds three formulae from upstream binary releases.
Their declared platforms determine which assets the updater requires and
which installation tests run on each CI host.

| Formula | macOS | Linux | Upstream assets |
|:--|:--|:--|:--|
| [rustfs](https://github.com/rustfs/rustfs/releases) | Apple Silicon | arm64, x86_64 | Versioned ZIP archives, musl on Linux |
| [vector](https://github.com/vectordotdev/vector/releases) | Apple Silicon | arm64, x86_64 | Tarballs, musl on Linux |
| [vip-manager](https://github.com/cybertec-postgresql/vip-manager/releases) | Unsupported | arm64, x86_64 | Linux tarballs |

Homebrew enforces the architecture and OS requirements at install time.
The vip-manager test only reads version and help output. Managing a local
virtual IP requires network administration privileges.

## Added from infra-pkg

The initial intake adds 20 projects:

`agentsview`, `alertmanager`, `blackbox-exporter`, `headscale`,
`kafka-exporter`, `loki-canary`, `mongodb-exporter`, `mtail`,
`mysqld-exporter`, `nginx-exporter`, `pgbackrest-exporter`, `pgschema`,
`pg-timetable`, `pushgateway`, `redis-exporter`, `sabiql`, `sql-studio`,
`stalwart`, `victoria-traces`, and `zfs-exporter`.

The 2026-10-27 intake adds `kes`, `pgbot`, `pggo`, `pgterm`, and `tigerbeetle`.
`pgterm` depends on `pgbot` for diagnostics. Silo, Silo Console, and the
`pgsty/mc` client (`mcli`) were already present and are refreshed in this batch.

The 2026-12-03 release adds `pgsty/pgext` v1.8.0 as `pgext`. It provides all four
native archives and SHA-256 digests and has no equivalent Core formula. Its
repository catalog preview runs without a database; extension builds require
a supported Linux builder, while the local catalog server requires PostgreSQL.

The 2026-12-18 intake adds four projects with binaries for all four platforms.

- `vmutils` and `victoria-metrics-cluster` share a VictoriaMetrics release.
  The cluster archives have a `-cluster` suffix. Core's `victoriametrics` ships
  the single-node server.
- `vlutils` installs `vlagent` and `vlogscli` from VictoriaLogs. The server is
  available separately as `victorialogs` in Core.
- `tigerfs` uses NFS on macOS and FUSE on Linux. Linux mounts need access to
  `/dev/fuse` and the system FUSE 3 mount helper. The formula checks version
  and mount help without mounting a database or installing agent skills.

## Already covered by Homebrew

These `infra-pkg` projects have a Homebrew Core Formula or default Cask and are
not duplicated here:

- Core Formulae include `asciinema`, `caddy`, `cloudflared`, `code-server`,
  `dblab`, `duckdb`, `etcd`, `garage`, `golang`, `gost`, `grafana`, `hugo`,
  `juicefs`, `kafka`, `logcli`, `loki`, `nodejs`, `openbao`, `opencode`,
  `opentofu`, `pgstream`, `postgrest`, `prometheus`, `promtail`, `rainfrog`,
  `rclone`, `restic`, `seaweedfs`, `sqlcmd`, `tailcat`, `mcp-toolbox`, `uv`,
  `v2ray`, and `xray`.
- Equivalent Core names cover `node-exporter` as `node_exporter`,
  `victoria-metrics` as `victoriametrics`, and `victoria-logs` as
  `victorialogs`.
- Default Casks cover VS Code, Codex, Claude Code, and their native macOS
  installation paths.
- Crush already documents its maintained upstream Homebrew tap as
  `charmbracelet/tap/crush`.

PGSTY's `pig` remains in this repository despite the Core name collision,
because Core's `pig` is the unrelated Apache Pig project. The fully qualified
name is therefore part of its installation contract.

## Deferred

- `npgsqlrest` and `pg-hardstorage`: current release assets
  provide Darwin arm64 but not Darwin amd64.
- `timescaledb-event-streamer` and `timescaledb-tools`: current release assets
  provide Darwin amd64 but not Darwin arm64. The tools archive was inspected;
  both `timescaledb-tune` and `timescaledb-parallel-copy` are x86_64 binaries.
- `pgrundev/pgsync`: v0.1.1 is marked prerelease. Core's `pgsync` is the unrelated
  `ankane/pgsync`; it does not cover this project.
- `promscale`: upstream is discontinued and the retained release is obsolete.
- Grafana datasource plugins are distributed through Grafana's plugin manager,
  rather than installed as standalone commands.
- Remaining recipes do not currently publish the complete four-platform native
  binary matrix required by this repository.
