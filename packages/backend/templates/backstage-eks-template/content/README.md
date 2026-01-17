# EKS Cluster: ${{ values.name }}

This repository contains Terraform configuration to provision an AWS EKS cluster.

## Cluster Details

- **Name**: ${{ values.name }}
- **Region**: ${{ values.region }}
- **Node Group Size**: ${{ values.nodeGroupSize }}
- **Instance Type**: ${{ values.instanceType }}

## Prerequisites

1. AWS CLI configured with appropriate permissions
2. Terraform >= 1.0 installed
3. kubectl installed

## Deployment

1. Initialize Terraform:
   ```bash
   terraform init
   ```

2. Plan the deployment:
   ```bash
   terraform plan
   ```

3. Apply the configuration:
   ```bash
   terraform apply
   ```

## Connecting to the Cluster

After deployment, configure kubectl:

```bash
aws eks update-kubeconfig --region ${{ values.region }} --name ${{ values.name }}
```

Verify connection:
```bash
kubectl get nodes
```

## Cleanup

To destroy the cluster:
```bash
terraform destroy
```

## Architecture

This template creates:
- VPC with public and private subnets across 3 AZs
- EKS cluster with managed node groups
- Security groups and IAM roles
- NAT Gateway for private subnet internet access

## Monitoring and Logging

Consider enabling:
- CloudWatch Container Insights
- AWS Load Balancer Controller
- Cluster Autoscaler
- Metrics Server