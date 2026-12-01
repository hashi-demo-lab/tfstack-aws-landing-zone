# Unique identity token per team deployment
identity_token "aws_team1" {
  audience = ["aws.workload.identity"]
}

identity_token "aws_team2" {
  audience = ["aws.workload.identity"]
}

identity_token "aws_team3" {
  audience = ["aws.workload.identity"]
}

# Access the 'tfstacks_vars_role_arn' variable set to retrieve role_arn
store "varset" "stacks_role_config" {
  name     = "tfstacks_vars_role_arn"
  category = "terraform"
}

# Deployment group for both team deployments
#deployment_group "dev_teams_auto" {}

deployment "vpc-team1-simon-dev" {
  #deployment_group = deployment_group.dev_teams_auto

  inputs = {
    aws_region         = "ap-southeast-2"
    vpc_name           = "team1-dev-vpc"
    vpc_cidr           = "10.0.0.0/16"
    azs                = ["ap-southeast-2a", "ap-southeast-2b", "ap-southeast-2c"]
    private_subnets    = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
    public_subnets     = ["10.0.101.0/24", "10.0.102.0/24", "10.0.103.0/24"]
    enable_nat_gateway = true
    enable_vpn_gateway = false
    environment        = "dev"
    # role_arn           = "arn:aws:iam::855831148133:role/tfstacks-role"
    role_arn       = store.varset.stacks_role_config.stable.vpc-team1-simon-dev_role_arn
    identity_token = identity_token.aws_team1.jwt
  }

destroy = true

}

# publish_output "vpc_id_team1" {
#   description = "VPC ID for Team 1"
#   value       = deployment.vpc-team1-simon-dev.vpc_id
# }

# publish_output "private_subnets_team1" {
#   description = "Private Subnets for Team 1"
#   value       = deployment.vpc-team1-simon-dev.private_subnets
# }


deployment "vpc-team2-jessica-dev" {
  #   deployment_group = deployment_group.dev_teams_auto

  inputs = {
    aws_region         = "ap-southeast-1"
    vpc_name           = "team2-dev-vpc"
    vpc_cidr           = "10.1.0.0/16"
    azs                = ["ap-southeast-1a", "ap-southeast-1b", "ap-southeast-1c"]
    private_subnets    = ["10.1.1.0/24", "10.1.2.0/24", "10.1.3.0/24"]
    public_subnets     = ["10.1.101.0/24", "10.1.102.0/24", "10.1.103.0/24"]
    enable_nat_gateway = true
    enable_vpn_gateway = false
    environment        = "dev"
    # role_arn           = "arn:aws:iam::034362039150:role/stacks-jessicaorg-ahm-hackathon"
    role_arn       = store.varset.stacks_role_config.stable.vpc-team2-jessica-dev_role_arn
    identity_token = identity_token.aws_team2.jwt
  }
  destroy = true
}

# publish_output "vpc_id_team2" {
#   description = "VPC ID for Team 2"
#   value       = deployment.vpc-team2-jessica-dev.vpc_id
# }

# publish_output "private_subnets_team2" {
#   description = "Private Subnets for Team 2"
#   value       = deployment.vpc-team2-jessica-dev.private_subnets
# }


deployment "vpc-team3-pranit-dev" {
  #   deployment_group = deployment_group.dev_teams_auto

  inputs = {
    aws_region         = "ap-south-1"
    vpc_name           = "team3-dev-vpc"
    vpc_cidr           = "10.1.0.0/16"
    azs                = ["ap-south-1a", "ap-south-1b", "ap-south-1c"]
    private_subnets    = ["10.1.1.0/24", "10.1.2.0/24", "10.1.3.0/24"]
    public_subnets     = ["10.1.101.0/24", "10.1.102.0/24", "10.1.103.0/24"]
    enable_nat_gateway = true
    enable_vpn_gateway = false
    environment        = "dev"
    # role_arn           = "arn:aws:iam::124355636080:role/Terraform-service-account-role"
    role_arn       = store.varset.stacks_role_config.stable.vpc-team3-pranit-dev_role_arn
    identity_token = identity_token.aws_team3.jwt
  }
  destroy = true
}

# publish_output "vpc_id_team3" {
#   description = "VPC ID for Team 3"
#   value       = deployment.vpc-team3-pranit-dev.vpc_id
# }

# publish_output "private_subnets_team3" {
#   description = "Private Subnets for Team 3"
#   value       = deployment.vpc-team3-pranit-dev.private_subnets
# }
