aws ec2 describe-instance-types   --region ca-central-1   --filters Name=free-tier-eligible,Values=true   --query "InstanceTypes[].InstanceType"   --output table
