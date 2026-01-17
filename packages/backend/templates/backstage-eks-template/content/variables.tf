variable "region" {
  description = "AWS region"
  type        = string
  default     = "${{ values.region }}"
}

variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
  default     = "${{ values.name }}"
}

variable "node_group_size" {
  description = "Desired number of worker nodes"
  type        = number
  default     = ${{ values.nodeGroupSize }}
}

variable "instance_type" {
  description = "EC2 instance type for worker nodes"
  type        = string
  default     = "${{ values.instanceType }}"
}