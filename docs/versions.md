# Versions compatibility

Below you can find the versions of software components and platforms that have been tested and are confirmed to work with each specific Operator version. Other software and platform versions might work, but we have not tested them and cannot guarantee their compatibility.

## Cluster components

| Operator | [Percona Server for MySQL :octicons-link-external-16:](https://www.percona.com/software/mysql-database/percona-server) | [Percona XtraBackup :octicons-link-external-16:](https://www.percona.com/software/mysql-database/percona-xtrabackup) | [HA Proxy :octicons-link-external-16:](https://www.haproxy.org/) | [MySQL Router :octicons-link-external-16:](https://www.mysql.com/products/enterprise/router.html) | [Orchestrator :octicons-link-external-16:](https://github.com/percona/orchestrator) | [Percona Toolkit :octicons-link-external-16:](https://www.percona.com/percona-toolkit) |
|:--------|:--------|:---------------------------------------------------------------------------|:--------|:-----------|:-------------|:-------------------|
|[1.3.1](ReleaseNotes/Kubernetes-Operator-for-PS-RN1.3.1.md)| 9.7.4-4.1, 8.4.13-13.1, 8.0.46-37.1 | 9.7.2-3.1, 8.4.0-8.1, 8.0.35-36.1 | 2.8.29-1 | 9.7.4-4.1, 8.4.13-13.1, 8.0.46-37.1 | 3.2.6-26.1 | 3.7.2-1 |
|[1.3.0](ReleaseNotes/Kubernetes-Operator-for-PS-RN1.3.0.md)| 9.7.2-2.1, 8.4.11-11.1, 8.0.46-37.1 | 9.7.1-rc1.1, 8.4.0-7.1, 8.0.35-36.1 | 2.8.29-1 | 9.7.2, 8.4.11, 8.0.46 | 3.2.6-24 | 3.7.2-1 |
|[1.2.0](ReleaseNotes/Kubernetes-Operator-for-PS-RN1.2.0.md)| 8.4.10-10.1, 8.0.46-37.1 | 8.4.0-6.1, 8.0.35-36.1 | 2.8.18-1 | 8.4.10, 8.0.46 | 3.2.6-22 | 3.7.1-4 |
|[1.1.0](ReleaseNotes/Kubernetes-Operator-for-PS-RN1.1.0.md)| 8.4.8-8.1, 8.0.45-36.1 | 8.4.0-5.1, 8.0.35-35.1 | 2.8.18-1 | 8.4.8, 8.0.45 | 3.2.6-20 | 3.7.1 |
|[1.0.0](ReleaseNotes/Kubernetes-Operator-for-PS-RN1.0.0.md)| 8.4.6-6.1, 8.0.43-34.1 | 8.4.0-4.1, 8.0.35-34.1 | 2.8.15 | 8.4.6-6.1, 8.0.43-34.1 | 3.2.6-18 | 3.7.0-2 |


## Platforms

| Operator | [GKE :octicons-link-external-16:](https://cloud.google.com/kubernetes-engine)         | [EKS :octicons-link-external-16:](https://aws.amazon.com)         | [Openshift :octicons-link-external-16:](https://www.redhat.com/en/technologies/cloud-computing/openshift) | [Minikube :octicons-link-external-16:](https://github.com/kubernetes/minikube)                          | [DigitalOcean Kubernetes Service (DOKS) :octicons-link-external-16:](https://docs.digitalocean.com/products/kubernetes/) |
|:--------|:------------|:------------|:------------|:--------------------|:------------|
|[1.3.1](ReleaseNotes/Kubernetes-Operator-for-PS-RN1.3.1.md)  | 1.34 - 1.36 | 1.34 - 1.37 | 4.19.51 - 4.22.18 | 1.39.0 | 1.37 |
|[1.3.0](ReleaseNotes/Kubernetes-Operator-for-PS-RN1.3.0.md)  | 1.34 - 1.36 | 1.34 - 1.37 | 4.19 - 4.22 | 1.39.0 | 1.37 |
|[1.2.0](ReleaseNotes/Kubernetes-Operator-for-PS-RN1.2.0.md)  | 1.33 - 1.35 | 1.33 - 1.36 | 4.18 - 4.22 | 1.38.1 | |
|[1.1.0](ReleaseNotes/Kubernetes-Operator-for-PS-RN1.1.0.md)  | 1.32 - 1.35 | 1.33 - 1.35 | 4.18 - 4.21 | 1.38.1 | |
|[1.0.0](ReleaseNotes/Kubernetes-Operator-for-PS-RN1.0.0.md)  | 1.31 - 1.33 | 1.31 - 1.34 | 4.16 - 4.20 |  1.37.0 | |
