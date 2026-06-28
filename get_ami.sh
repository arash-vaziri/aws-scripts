for REGION in us-east-1 us-east-2 ca-central-1; do
  AMI_ID=$(aws ssm get-parameter \
    --region "$REGION" \
    --name /aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64 \
    --query "Parameter.Value" \
    --output text)

  echo "$REGION: $AMI_ID"
done
