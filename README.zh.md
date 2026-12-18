# PGSTY Infra

[English](README.md) · [PGSTY](https://pgsty.com)

这是 PGSTY 与基础设施软件的 Homebrew 仓库。各配方固定上游原生二进制包和 SHA-256。
多数配方支持 Apple Silicon、Intel macOS、arm64 Linux 与 x86_64 Linux。平台限制见下文。

## 安装

源码仓库现已按 Homebrew 约定命名为
[`pgsty/homebrew-infra`](https://github.com/pgsty/homebrew-infra)，因此可以直接
使用短名称添加 Tap：

```bash
brew tap pgsty/infra

brew install pgsty/infra/silo pgsty/infra/silo-console pgsty/infra/kes pgsty/infra/mcli
brew install pgsty/infra/pig pgsty/infra/pgext
brew install pgsty/infra/alertmanager
brew install pgsty/infra/pgschema
```

与 Homebrew Core 重名的软件应始终使用全名。尤其是 `pgsty/infra/pig` 代表
PGSTY PostgreSQL CLI，而 Core 中的 `pig` 是 Apache Pig。

`agentsview` 的发行版二进制在 Apple Silicon 和 Intel Mac 上均要求
macOS 26（Tahoe）或更新版本。

已有的 `pgsty/tap` 安装会通过 GitHub 仓库重定向继续工作；新安装和文档统一
使用 `pgsty/infra` 作为规范名称。

## PGSTY 软件

| Formula | 安装命令 | 用途 | 发布来源 |
|:--|:--|:--|:--|
| `silo` | `silo` | S3 兼容对象存储服务 | [`pgsty/silo`](https://github.com/pgsty/silo/releases) |
| `silo-console` | `silo-console` | 对象存储管理控制台 | [`pgsty/silo-console`](https://github.com/pgsty/silo-console/releases) |
| `kes` | `kes` | Silo 密钥加密服务 | [`pgsty/kes`](https://github.com/pgsty/kes/releases) |
| `mcli` | `mcli` | Silo/S3 命令行客户端 | [`pgsty/mc`](https://github.com/pgsty/mc/releases) |
| `pig` | `pig` | PostgreSQL 扩展包管理与运维 CLI | [`pgsty/pig`](https://github.com/pgsty/pig/releases) |
| `pgext` | `pgext` | PostgreSQL 扩展构建与目录管理 CLI | [`pgsty/pgext`](https://github.com/pgsty/pgext/releases) |
| `barn` | `barn` | Pigsty 开发虚拟机的原生 QEMU 运行时；使用 `barn up` 启动、`barn ssh` 连接 | [`pgsty/barn`](https://github.com/pgsty/barn/releases) |
| `sow` | `sow` | 本地 RPM/DEB 软件仓库管理器 | [`pgsty/sow`](https://github.com/pgsty/sow/releases) |
| `pg-exporter` | `pg_exporter` | PostgreSQL/PgBouncer Prometheus 监控导出器 | [`pgsty/pg_exporter`](https://github.com/pgsty/pg_exporter/releases) |

`pgsty/mc` 客户端的配方名和安装后的命令名均为 `mcli`。

`pgext` 可在 macOS 上预览 Linux 软件仓库配置。扩展包构建需要受支持的 Linux
构建环境；本地目录服务需要通过 `PGURL` 配置 PostgreSQL 数据库。

安装 Barn 预编译发行版：

```bash
brew install pgsty/infra/barn
```

Homebrew 安装 Barn CLI、配套 hosts helper 与 QEMU，不需要 Go。Barn 稳定版
在 Apple Silicon 上附带已签名、公证的原生 `Barn.app`，安装到版本私有的
`libexec` 目录，`barn mac` 自动发现匹配的 runner。macOS 客户机要求
Apple Silicon 与 macOS 27 或更新版本；Linux 客户机使用 QEMU。

自动更新器只选择 Barn 稳定发行版，并同时刷新四个平台的资产和校验值；
Draft 与 prerelease 均不纳入自动更新。

## 额外基础设施软件

以下项目来自 [`pgsty/infra-pkg`](https://github.com/pgsty/infra-pkg) 清单，均支持
arm64 和 x86_64 Linux。`rustfs` 和 `vector` 在 macOS 上仅支持 Apple Silicon。
`vip-manager` 仅支持 Linux。

| Formula | 安装命令 | 用途 |
|:--|:--|:--|
| `agentsview` | `agentsview` | 查看 AI 编程代理会话与成本 |
| `alertmanager` | `alertmanager`, `amtool` | Prometheus 告警路由与管理 |
| `blackbox-exporter` | `blackbox_exporter` | HTTP、DNS、TCP、ICMP 与 gRPC 探测 |
| `headscale` | `headscale` | 自托管 Tailscale 控制服务 |
| `kafka-exporter` | `kafka_exporter` | Kafka Prometheus 指标导出器 |
| `loki-canary` | `loki-canary` | Loki 端到端可用性验证器 |
| `mongodb-exporter` | `mongodb_exporter` | MongoDB Prometheus 指标导出器 |
| `mtail` | `mtail` | 从应用日志中提取指标 |
| `mysqld-exporter` | `mysqld_exporter` | MySQL Prometheus 指标导出器 |
| `nginx-exporter` | `nginx_exporter` | NGINX Prometheus 指标导出器 |
| `pg-timetable` | `pg_timetable` | PostgreSQL 作业调度器 |
| `pgbackrest-exporter` | `pgbackrest_exporter` | pgBackRest Prometheus 指标导出器 |
| `pgbot` | `pgbot` | PostgreSQL 诊断与基线对比 |
| `pggo` | `pggo` | 面向脚本和代理、输出 JSON 的 PostgreSQL CLI |
| `pgschema` | `pgschema` | PostgreSQL 声明式 Schema 迁移工具 |
| `pgterm` | `pgterm` | PostgreSQL 终端工作台；自动安装 `pgbot` 依赖 |
| `pushgateway` | `pushgateway` | 短生命周期任务的 Prometheus 网关 |
| `redis-exporter` | `redis_exporter` | Redis Prometheus 指标导出器 |
| `rustfs` | `rustfs` | 兼容 S3 的分布式对象存储服务 |
| `sabiql` | `sabiql` | PostgreSQL 终端客户端 |
| `sql-studio` | `sql-studio` | 多数据库终端 SQL 浏览器 |
| `stalwart` | `stalwart` | 邮件与协作服务器 |
| `tigerbeetle` | `tigerbeetle` | 金融交易数据库 |
| `tigerfs` | `tigerfs` | 将 PostgreSQL 数据库挂载为文件系统 |
| `vector` | `vector` | 采集、转换和转发日志、指标与链路追踪数据 |
| `victoria-metrics-cluster` | `vminsert`, `vmselect`, `vmstorage` | VictoriaMetrics 集群的写入、查询和存储节点 |
| `victoria-traces` | `victoria-traces` | OpenTelemetry 链路追踪后端 |
| `vip-manager` | `vip-manager` | 根据 etcd、Consul 或 Patroni 中的主节点状态管理虚拟 IP |
| `vlutils` | `vlagent`, `vlogscli` | VictoriaLogs 日志转发和交互式查询工具 |
| `vmutils` | `vmagent`, `vmalert`, `vmalert-tool`, `vmauth`, `vmbackup`, `vmctl`, `vmrestore` | VictoriaMetrics 监控、迁移与备份工具 |
| `zfs-exporter` | `zfs_exporter` | ZFS Prometheus 指标导出器 |

TigerFS 在 macOS 上使用 NFS 挂载，在 Linux 上需要访问 `/dev/fuse` 并使用系统的
FUSE 3 挂载工具。安装时不会挂载数据库。运行 `tigerfs mount --help` 可查看连接方式
与只读挂载选项 `--read-only`。

准入标准、Homebrew Core 等价名称以及因 macOS 架构不完整或额外内核/运行时依赖
而暂缓的项目，详见 [CANDIDATES.md](CANDIDATES.md)。

## 常用操作

```bash
brew update
brew upgrade pgsty/infra/pig pgsty/infra/silo pgsty/infra/alertmanager
brew uninstall pgsty/infra/alertmanager
brew untap pgsty/infra
```

Silo 带有可选的 Homebrew 服务定义：

```bash
brew services start pgsty/infra/silo
brew services stop pgsty/infra/silo
```

启动生产服务前请设置安全凭据。`brew info pgsty/infra/silo` 会显示数据目录与
服务说明。

## 发布完整性与自动更新

- 每个配方固定其支持的所有 OS/CPU 组合的 Release 资产与 SHA-256。
- 发布自动更新器对所有配方均忽略 Draft 与 prerelease。
- 没有任何二进制附件的源码型 GitHub Release 会发出警告并跳过；有部分二进制
  但缺少配方声明支持的平台时，更新器会报错并停止更新。
- 定时任务发现更新后，将校验过的配方推送到 `automation/formula-updates` 并创建或刷新 PR。
  如果 GitHub 策略禁止自动创建 PR，任务摘要会给出手动创建 PR 的链接，分支测试照常运行。
- Homebrew CI 在每次推送时对 `pgsty/infra` 显式执行 `style`、跨平台
  `readall` 与 `audit`。PR 和自动更新分支还会在各平台上安装、测试该平台支持的所有配方。

维护流程见 [CONTRIBUTING.md](CONTRIBUTING.md)，供应链或安全问题见
[SECURITY.md](SECURITY.md)。

## 本地验收

```bash
brew tap pgsty/infra /absolute/path/to/homebrew-infra
./scripts/check.sh
```

该命令会检查 Ruby 语法、更新器不变量、当前 Release 元数据、Homebrew 风格
以及严格在线审计。
