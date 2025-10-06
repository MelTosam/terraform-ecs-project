# Variables
$region = "eu-west-1"
$vpcId = "vpc-0556fbfed274c8365"

# 1. Detach and delete Internet Gateways
$igws = aws ec2 describe-internet-gateways --region $region --query "InternetGateways[?Attachments[?VpcId=='$vpcId']].InternetGatewayId" --output json | ConvertFrom-Json

foreach ($igw in $igws) {
    Write-Host "Detaching IGW $igw from VPC $vpcId..."
    aws ec2 detach-internet-gateway --internet-gateway-id $igw --vpc-id $vpcId --region $region
    Write-Host "Deleting IGW $igw..."
    aws ec2 delete-internet-gateway --internet-gateway-id $igw --region $region
}

# 2. Delete all subnets in the VPC
$subnets = aws ec2 describe-subnets --region $region --query "Subnets[?VpcId=='$vpcId'].SubnetId" --output json | ConvertFrom-Json

foreach ($subnet in $subnets) {
    Write-Host "Deleting subnet $subnet..."
    aws ec2 delete-subnet --subnet-id $subnet --region $region
}

# 3. Delete the VPC
Write-Host "Deleting VPC $vpcId..."
aws ec2 delete-vpc --vpc-id $vpcId --region $region

# 4. Verification
Write-Host "`nRemaining VPCs in region $region:"
aws ec2 describe-vpcs --region $region --query 'Vpcs[*].{ID:VpcId,CIDR:CidrBlock,State:State}' --output table
