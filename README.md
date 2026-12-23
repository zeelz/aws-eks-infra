## This project provisions AWS EKS cluster with terraform


## GITHUB ACTION

remote: origin (zeelz:zeelz/aws-eks-infra.git)
branch: main

## GITLAB CI

remote: gitlab (gitlab:aws-projects-group/aws-eks-infra.git)
branch: main | dev

Change to TF_ACTION variable to "provision" or "destroy" as needed
TF_ACTION: "provision" | "destroy"

## Terraform

Terraform state file - s3://zeelz-terraform-bucket