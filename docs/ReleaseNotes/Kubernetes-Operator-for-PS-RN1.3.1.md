# Percona Operator for MySQL 1.3.1 ({{date.1_3_1}})

[Installation](../System-Requirements.md#installation-guidelines){.md-button}

This release provides security update fixes for CVE-2026-114952 in Percona Server for MySQL 8.4.13. Starting with version 1.3.1, the Operator authenticates requests to the XtraBackup sidecar with the backup user. For a cluster with `crVersion` 1.3.1 or higher, the per-Pod and primary Services do not include the sidecar port.

## Changelog

### Improvements

* [K8SPS-1009](https://perconadev.atlassian.net/browse/K8SPS-1009) - Group Replication clusters can now upgrade from Percona Server for MySQL 8.4.11 to 8.4.13 without the Pod staying down. MySQL Shell 26.10.0 requires InnoDB Cluster metadata 2.4.0, and the Operator upgrades that metadata after the instance rejoins and after a full cluster crash recovery.

### Bug Fixes

* [K8SPS-1011](https://perconadev.atlassian.net/browse/K8SPS-1011) - Fixed restores of backups taken on an earlier Percona Server for MySQL 8.4 release so they succeed on 8.4.13. Restore and point-in-time recovery jobs remove the old InnoDB Cluster metadata before MySQL Shell configures the instance, except when the cluster uses manual bootstrap.

* [K8SPS-1012](https://perconadev.atlassian.net/browse/K8SPS-1012) - Fixed cross-site replication on Percona Server for MySQL 8.4.13 so a replica cluster can join the ClusterSet. The clusterset user on MySQL 8.4 now has the TRANSACTION_GTID_TAG privilege that MySQL Shell 26.10.0 needs to create that replica.

## Supported software

--8<-- [start:software]

The Operator was developed and tested with the following software:

* Percona Server for MySQL 9.7.4-4.1
* Percona Server for MySQL 8.4.13-13.1
* Percona Server for MySQL 8.0.46-37.1
* XtraBackup 9.7.2-3.1
* XtraBackup 8.4.0-8.1
* XtraBackup 8.0.35-36.1
* MySQL Router 9.7.4-4.1
* MySQL Router 8.4.13-13.1
* MySQL Router 8.0.46-37.1
* HAProxy 2.8.29-1
* Orchestrator 3.2.6-26.1
* Percona Toolkit 3.7.2-1
* Log collector (Fluent Bit) 5.2.1-1
* PMM Client 3.11.0
* PMM Server 3.11.0
* Cert Manager 1.21.2
* Percona Binlog Server 0.5.0

Other options may also work but have not been tested.

--8<-- [end:software]

## Supported platforms

Percona Operators are designed for compatibility with all [CNCF-certified :octicons-link-external-16:](https://www.cncf.io/training/certification/software-conformance/) Kubernetes distributions. Our release process includes targeted testing and validation on major cloud provider platforms and OpenShift, as detailed below:

--8<-- [start:platforms]

* [Google Kubernetes Engine (GKE) :octicons-link-external-16:](https://cloud.google.com/kubernetes-engine) 1.34 - 1.36
* [Amazon Elastic Kubernetes Service (EKS) :octicons-link-external-16:](https://aws.amazon.com/eks/) 1.34 - 1.37
* [DigitalOcean Kubernetes Service (DOKS) :octicons-link-external-16:](https://docs.digitalocean.com/products/kubernetes/) 1.37
* [OpenShift :octicons-link-external-16:](https://www.openshift.com) 4.19 - 4.22
* [Minikube :octicons-link-external-16:](https://minikube.sigs.k8s.io/docs/) 1.37.0 with Kubernetes v1.34.0

--8<-- [end:platforms]

This list only includes the platforms on which the Percona Operators are specifically tested as part of the release process. Compatibility with other Kubernetes flavors and versions depends on the backward compatibility provided by Kubernetes itself.

## Percona certified images

Find Percona's certified Docker images that you can use with Percona Operator for MySQL based on Percona Server for MySQL in the following table:

--8<-- [start:images]

| Image                                                                   | Digest                                                           |
|:----------------------------------------------------------------------|:-----------------------------------------------------------------|
| percona/percona-server-mysql-operator:1.3.1                             |                                                                  |
| percona/percona-server-mysql-operator:1.3.1 (ARM64)                     |                                                                  |
| percona/percona-server:9.7.4-4.1                                        | 4e06ae8f3ca53fd223cf730dae486f421b46b18bca2a8f255f05f57e582c3e2e |
| percona/percona-server:9.7.4-4.1 (ARM64)                                | 1cbb015cc30af117004e3d3f6b939ecd20de69155194108bcf54b3e16860128d |
| percona/percona-server:8.4.13-13.1                                      | 98813b5f4d8ba49aade903449810fd2f298dad955de1537525132bf2582f406b |
| percona/percona-server:8.4.13-13.1 (ARM64)                              | 31edfe5149b5bd1f649bfe2e336fc862aa45c4b437ad1f3ffa7ff4f1a9f3c924 |
| percona/percona-server:8.0.46-37.1                                      | 2fb8f1c992bc86f0bf4fa0aa174bbb1946f8867a7518278beec801a0bd2bf9e3 |
| percona/percona-server:8.0.46-37.1 (ARM64)                              | 6ad92144acf2fc99728a8280d0921865e5fba05a10d8a9fbd20292749554cd75 |
| percona/percona-xtrabackup:9.7.2-3.1                                    | 490dd9bf829528cfd6d2a50162d7a9fa480426616d4fa1f4e12b9a128e6e966f |
| percona/percona-xtrabackup:9.7.2-3.1 (ARM64)                            | f90474cf7c9ae9c6efdbbcff0f2a8a307949b59bb9768acbb8faa361fe2c1365 |
| percona/percona-xtrabackup:8.4.0-8.1                                    | 1c336114cf7f011745db06681e6356a7e0971886480f36a5e3d4b12c60230149 |
| percona/percona-xtrabackup:8.4.0-8.1 (ARM64)                            | a3359d80c805657f7fd28776128502419f63d475bc62a4ce759b79ad70f02f7c |
| percona/percona-xtrabackup:8.0.35-36.1                                  | 2632657137c57a0ed626f2c731880f57a0dec368bcaf369a75f7c5321ac4de04 |
| percona/percona-xtrabackup:8.0.35-36.1 (ARM64)                          | cf497d686fc41f250a16f55916a7796e2224d73d8089b531da5d87bc3aa228a1 |
| percona/percona-mysql-router:9.7.4                                      | e9c82b63eb644b3298b64d3ebe18999153810da25d0ac84e5c8f4a755f196e02 |
| percona/percona-mysql-router:9.7.4 (ARM64)                              | 4c90d6924efa9ee2df6b01843f2eff17b41d88adff18f068d7406270b0203a07 |
| percona/percona-mysql-router:8.4.13                                     | 8a15390fb7cc9194a19c127d49dbab814565d91b2630224c2e97c889e62326e6 |
| percona/percona-mysql-router:8.4.13 (ARM64)                             | 583eeeaaa13d9db8423be1ea1b1a7a6176cc882814a72a4ac4d991b56c345439 |
| percona/percona-mysql-router:8.0.46                                     | c4bc771a9273bf8ea511723158cdf5d955df704183dc235bd1fdc58b7505309b |
| percona/percona-mysql-router:8.0.46 (ARM64)                             | 9367603a23cd3a07458dd98dce39003e946d827bc35532a571026ca365c1dd00 |
| percona/percona-orchestrator:3.2.6-26.1                                 | 78dd823071b84657d5c272c351d1aa807c5aebb64e7582f9574caccae6552256 |
| percona/percona-orchestrator:3.2.6-26.1 (ARM64)                         | 1d98bd8a0364d249430545a4606c7313b7d8304a8696189e720cd90faf59f6f2 |
| percona/haproxy:2.8.29-1                                                | 7d9585b42e218351c57428475b982ba7e5a333044bb916e0f9777592e35a18dd |
| percona/haproxy:2.8.29-1 (ARM64)                                        | c06316060b2a8b377c03d7452fab8c12b419b153e42123fc6201f18010cc6a4e |
| percona/percona-toolkit:3.7.2-1                                         | 0db2f4c4bddbb302f208e693a1267fca09a2548fa6f6b18b3ea5f6b8ea87945e |
| percona/percona-toolkit:3.7.2-1 (ARM64)                                 | 78fda8fa3056a5ea2f69ebd45d51d7cf050b1ee7392ebb29f814d5049b015254 |
| percona/fluentbit:5.2.1-1                                               | aa919be59b287a11ad80ca4cfcdb08f2d8492f1785b6ff223090651f36c7cb19 |
| percona/fluentbit:5.2.1-1 (ARM64)                                       | 0efdbcee3f877c5b671859de177c9e43db7c62fda9cf3deceb41febfd4405161 |
| percona/pmm-client:3.11.0                                               | 39c7a93467cfbbd85603c788011acc09efdf18c2208824486f2aff0c00d63fd4 |
| percona/pmm-client:3.11.0 (ARM64)                                       | fe1097d4ad6966b31a3bf4c907cb583ca64fb24e25a7a5f32ae22b5382662c8c |
| percona/pmm-server:3.11.0                                               | 7acf355d224bd41531e4b2bd5769caf64db9e24ee403d53d8a97f3ccfd5fcef6 |
| percona/pmm-server:3.11.0 (ARM64)                                       | 855278c3fc43118628926ad266de69cecaa36cce7a87afff857eb03278ff061b |
| percona/percona-server-mysql-operator:1.3.1-binlog-server-0.5.0         |                                                                  |
| percona/percona-server-mysql-operator:1.3.1-binlog-server-0.5.0 (ARM64) |                                                                  |

--8<-- [end:images]

[Find images for previous versions :octicons-link-external-16:](https://docs.percona.com/legacy-documentation/){.md-button}
