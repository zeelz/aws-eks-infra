aws_region   = "us-east-1"
cluster_name = "eks-cluster-12"
vpc_id = "vpc-0daa5a5bfcb587f51"

# 2 public + 2 private
subnet_ids = [
    "subnet-0cf025377e84b4301",
    "subnet-03a259eab6df2eb75",
    "subnet-00c0e85fe8ef58785",
    "subnet-0252339aac3f8f20f"
]

# Worker nodes
private_subnet_ids = [
    "subnet-0cf025377e84b4301",
    "subnet-0252339aac3f8f20f"
]

cluster_role_arn = "arn:aws:iam::553917154144:role/eks-cluster-role"
node_group_role_arn = "arn:aws:iam::553917154144:role/node-group-role"

console_admin_principal_arn = "arn:aws:iam::553917154144:root"
console_admin_policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSAdminViewPolicy"

gitlab_access_principal_arn = "arn:aws:iam::553917154144:role/oidc-role-gitlab"
gitlab_access_policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"

# FOR NAT GATEWAY

private_route_table_id = "rtb-03ef6d439bb6f2d56"
# Create a route in the rt with natgw as target

