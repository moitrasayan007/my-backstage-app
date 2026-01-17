# Step-by-Step Deployment Guide

## Prerequisites Setup

### 1. Install Required Tools
```bash
# Install Node.js and npm
brew install node

# Install Backstage CLI
npm install -g @backstage/cli

# Install Terraform
brew install terraform

# Install AWS CLI
brew install awscli

# Install kubectl
brew install kubectl
```

### 2. Configure AWS Credentials
```bash
aws configure
# Enter your AWS Access Key ID, Secret Access Key, and region
```

## Backstage Setup

### 3. Create New Backstage App
```bash
npx @backstage/create-app@latest
# Follow prompts to create your app
cd my-backstage-app
```

### 4. Register the EKS Template
```bash
# Copy the template to your Backstage app
cp -r /Users/sayanmoitra/Projects/backstage-eks-template ./packages/backend/templates/

# Edit app-config.yaml to include the template
```

Add to `app-config.yaml`:
```yaml
catalog:
  locations:
    - type: file
      target: ./packages/backend/templates/backstage-eks-template/template.yaml
```

### 5. Configure GitHub Integration
Add to `app-config.yaml`:
```yaml
integrations:
  github:
    - host: github.com
      token: ${GITHUB_TOKEN}

scaffolder:
  actions:
    - fetch:template
    - publish:github
    - catalog:register
```

### 6. Start Backstage
```bash
# Set environment variables
export GITHUB_TOKEN=your_github_token

# Start the app
yarn dev
```

## Deploy EKS Cluster

### 7. Create EKS Cluster via Backstage
1. Open http://localhost:3000
2. Navigate to "Create Component"
3. Select "AWS EKS Cluster" template
4. Fill parameters:
   - Name: `my-eks-cluster`
   - Region: `us-west-2`
   - Node Group Size: `2`
   - Instance Type: `t3.medium`
   - Repository: `github.com/yourusername/my-eks-cluster`

### 8. Configure GitHub Secrets
In your generated repository, add secrets:
- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`

### 9. Deploy Infrastructure
```bash
# Clone the generated repository
git clone https://github.com/yourusername/my-eks-cluster
cd my-eks-cluster

# Manual deployment (optional)
terraform init
terraform plan
terraform apply

# Or push to main branch to trigger GitHub Actions
git push origin main
```

### 10. Connect to Cluster
```bash
# Update kubeconfig
aws eks update-kubeconfig --region us-west-2 --name my-eks-cluster

# Verify connection
kubectl get nodes
```

## Quick Start (Alternative)

If you want to deploy without Backstage:

```bash
# Clone the template
git clone /Users/sayanmoitra/Projects/backstage-eks-template
cd backstage-eks-template/content

# Replace template variables manually
sed -i '' 's/\${{ values.name }}/my-eks-cluster/g' *.tf
sed -i '' 's/\${{ values.region }}/us-west-2/g' *.tf
sed -i '' 's/\${{ values.nodeGroupSize }}/2/g' *.tf
sed -i '' 's/\${{ values.instanceType }}/t3.medium/g' *.tf

# Deploy
terraform init
terraform apply
```

## Troubleshooting

- **Permission Issues**: Ensure AWS user has EKS, EC2, VPC permissions
- **GitHub Integration**: Verify GITHUB_TOKEN has repo permissions
- **Template Not Found**: Check catalog locations in app-config.yaml
- **Terraform Errors**: Validate AWS credentials and region availability