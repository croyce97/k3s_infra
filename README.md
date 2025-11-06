# **AWS K3s Cluster Automation (Terraform + Ansible)**

This repository provides an **end-to-end setup** to deploy a lightweight **Kubernetes (K3s) cluster on AWS** using:

- **Terraform** → provisions all required AWS resources (VPC, subnets, security group, EC2)
- **Ansible** → installs and configures a K3s cluster (1 server + N agents)

## **Project Overview**

```yaml
.
├── terraform/            # Infrastructure as Code
│   ├── main.tf
│   ├── variables.tf
│   ├── providers.tf
│   ├── versions.tf
│   └── outputs.tf
│
├── ansible/              # Configuration management
│   ├── ansible.cfg
│   ├── inventory.ini
│   ├── site.yml
│   └── group_vars/
│       ├── k3s_server.yml
│       └── k3s_agent.yml
│
└── README.md             

```

Instruction files are stored in each folder.

## Test in master node

```bash
nguyenquangcanh@Royces-Mac ~ % ssh -i "WEB_APP.pem" ubuntu@ec2-52-207-69-237.compute-1.amazonaws.com

ubuntu@ip-10-0-0-160:~$ kubectl get nodes -o wide
NAME            STATUS   ROLES                  AGE     VERSION        INTERNAL-IP   EXTERNAL-IP   OS-IMAGE             KERNEL-VERSION   CONTAINER-RUNTIME
agent1          Ready    <none>                 3m11s   v1.33.5+k3s1   10.0.1.126    <none>        Ubuntu 22.04.5 LTS   6.8.0-1040-aws   containerd://2.1.4-k3s1
ip-10-0-0-160   Ready    control-plane,master   3m48s   v1.33.5+k3s1   10.0.0.160    <none>        Ubuntu 22.04.5 LTS   6.8.0-1040-aws   containerd://2.1.4-k3s1
ubuntu@ip-10-0-0-160:~$ kubectl get pods --all-namespaces
NAMESPACE     NAME                                      READY   STATUS      RESTARTS   AGE
kube-system   coredns-64fd4b4794-kwk57                  1/1     Running     0          3m56s
kube-system   helm-install-traefik-4p4kk                0/1     Completed   2          3m56s
kube-system   helm-install-traefik-crd-cqn7n            0/1     Completed   0          3m56s
kube-system   local-path-provisioner-774c6665dc-z6pl4   1/1     Running     0          3m56s
kube-system   metrics-server-7bfffcd44-zvh5g            1/1     Running     0          3m56s
kube-system   svclb-traefik-c9c47bd0-lmndj              2/2     Running     0          3m25s
kube-system   svclb-traefik-c9c47bd0-wkb49              2/2     Running     0          3m30s
kube-system   traefik-c98fdf6fb-7v2x6                   1/1     Running     0          3m30s

```

## **Summary Workflow**

1. **Authenticate to AWS**
2. **Run Terraform** → provision AWS infrastructure
3. **Copy outputs** → update Ansible inventory
4. **Run Ansible** → install & join K3s nodes
5. **Verify cluster**

### **Author**

**CanhNQ5** —  **FPT Software**

Automating Kubernetes infrastructure on AWS using Terraform & Ansible.