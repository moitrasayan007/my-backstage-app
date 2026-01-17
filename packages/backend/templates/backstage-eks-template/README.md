# Backstage EKS Template

This Backstage software template provisions AWS EKS clusters using Terraform.

## Usage

1. **Register the Template**: Add this template to your Backstage catalog by including the `template.yaml` in your Backstage configuration.

2. **Create New EKS Cluster**: 
   - Navigate to "Create Component" in Backstage
   - Select "AWS EKS Cluster" template
   - Fill in the required parameters:
     - Cluster name (lowercase, alphanumeric with hyphens)
     - AWS region
     - Node group size (1-10 nodes)
     - Instance type
     - GitHub repository URL

3. **Template Parameters**:
   - `name`: EKS cluster name
   - `region`: AWS deployment region
   - `nodeGroupSize`: Number of worker nodes
   - `instanceType`: EC2 instance type for nodes
   - `repoUrl`: GitHub repository for the generated code

## Generated Resources

The template creates:
- Complete Terraform configuration for EKS
- VPC with public/private subnets
- EKS managed node groups
- GitHub Actions CI/CD pipeline
- Backstage catalog registration
- Documentation and README

## Prerequisites

- AWS account with appropriate permissions
- GitHub repository access
- Backstage instance with GitHub integration
- AWS credentials configured in GitHub secrets:
  - `AWS_ACCESS_KEY_ID`
  - `AWS_SECRET_ACCESS_KEY`

## Template Structure

```
backstage-eks-template/
├── template.yaml           # Backstage template definition
└── content/               # Template content
    ├── catalog-info.yaml  # Backstage entity registration
    ├── main.tf           # Main Terraform configuration
    ├── variables.tf      # Terraform variables
    ├── outputs.tf        # Terraform outputs
    ├── README.md         # Generated project documentation
    ├── .gitignore        # Git ignore rules
    └── .github/
        └── workflows/
            └── deploy.yml # GitHub Actions workflow
```

## Customization

Modify the template to add:
- Additional AWS services (RDS, ElastiCache, etc.)
- Kubernetes add-ons (ALB Controller, Cluster Autoscaler)
- Monitoring and logging configurations
- Security policies and compliance checks