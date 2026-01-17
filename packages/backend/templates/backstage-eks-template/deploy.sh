#!/bin/bash

# Quick EKS Deployment Script
# Usage: ./deploy.sh <cluster-name> <region> <node-count> <instance-type>

set -e

CLUSTER_NAME=${1:-"my-eks-cluster"}
REGION=${2:-"us-west-1"}
NODE_COUNT=${3:-"2"}
INSTANCE_TYPE=${4:-"t3.medium"}

echo "Deploying EKS cluster: $CLUSTER_NAME in $REGION"

# Create deployment directory
mkdir -p "eks-$CLUSTER_NAME"
cd "eks-$CLUSTER_NAME"

# Copy and customize template files
cp ../content/*.tf .
cp ../content/.gitignore .

# Replace template variables
sed -i '' "s/\${{ values.name }}/$CLUSTER_NAME/g" *.tf
sed -i '' "s/\${{ values.region }}/$REGION/g" *.tf
sed -i '' "s/\${{ values.nodeGroupSize }}/$NODE_COUNT/g" *.tf
sed -i '' "s/\${{ values.instanceType }}/$INSTANCE_TYPE/g" *.tf

# Initialize and deploy
terraform init
terraform plan
terraform apply -auto-approve

# Configure kubectl
aws eks update-kubeconfig --region $REGION --name $CLUSTER_NAME

echo "EKS cluster $CLUSTER_NAME deployed successfully!"
echo "Test with: kubectl get nodes"