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

* Percona Server for MySQL 9.7.2-2.1
* Percona Server for MySQL 8.4.13-13.1
* Percona Server for MySQL 8.0.46-37.1
* XtraBackup 9.7.1-rc1.1
* XtraBackup 8.4.0-8.1
* XtraBackup 8.0.35-36.1
* MySQL Router 9.7.2
* MySQL Router 8.4.13-13.1
* MySQL Router 8.0.46
* HAProxy 2.8.29-1
* Orchestrator 3.2.6-24
* Percona Toolkit 3.7.2-1
* Log collector (Fluent Bit) 5.1.4-1
* PMM Client 3.10.0
* Cert Manager 1.21.2
* Percona Binlog Server 0.4.1

Other options may also work but have not been tested.

--8<-- [end:software]

## Supported platforms

Percona Operators are designed for compatibility with all [CNCF-certified :octicons-link-external-16:](https://www.cncf.io/training/certification/software-conformance/) Kubernetes distributions. Our release process includes targeted testing and validation on major cloud provider platforms and OpenShift, as detailed below:

--8<-- [start:platforms]

* [Google Kubernetes Engine (GKE) :octicons-link-external-16:](https://cloud.google.com/kubernetes-engine) 1.34 - 1.36
* [Amazon Elastic Kubernetes Service (EKS) :octicons-link-external-16:](https://aws.amazon.com/eks/) 1.34 - 1.37
* [DigitalOcean Kubernetes Service (DOKS) :octicons-link-external-16:](https://docs.digitalocean.com/products/kubernetes/) 1.37
* [OpenShift :octicons-link-external-16:](https://www.openshift.com) 4.19 - 4.22
* [Minikube :octicons-link-external-16:](https://minikube.sigs.k8s.io/docs/) 1.39.0 with Kubernetes v1.37.0

--8<-- [end:platforms]

This list only includes the platforms on which the Percona Operators are specifically tested as part of the release process. Compatibility with other Kubernetes flavors and versions depends on the backward compatibility provided by Kubernetes itself.

## Percona certified images

Find Percona's certified Docker images that you can use with Percona Operator for MySQL based on Percona Server for MySQL in the following table:

--8<-- [start:images]

--8<-- [end:images]

[Find images for previous versions :octicons-link-external-16:](https://docs.percona.com/legacy-documentation/){.md-button}
