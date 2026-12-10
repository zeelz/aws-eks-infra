# Existing public subnet
data "aws_subnet" "public" {
  id = var.subnet_ids[2] # 2nd & 3rd are public subnets
}

# Existing private route table
data "aws_route_table" "private" {
  route_table_id = var.private_route_table_id
}

# Elastic IP for NAT Gateway
resource "aws_eip" "nat" {
  domain = "vpc"

  tags = {
    Name = "${var.cluster_name}-nat-eip"
  }
}

# NAT Gateway in existing public subnet
resource "aws_nat_gateway" "main" {
  allocation_id = aws_eip.nat.id
  subnet_id     = data.aws_subnet.public.id

  tags = {
    Name = "${var.cluster_name}-nat-gateway"
  }

  depends_on = [
    aws_eip.nat
  ]
}

# Update existing private route table
resource "aws_route" "private_nat" {
  route_table_id         = data.aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.main.id
}