/*
* AWS Security Group Module
* Managed by Praveen Cherukuri
*/
#-------------------------------------------------Security Group Module-------------------------------------------------#
locals {
  # local to create a map of tags to be applied to EC2 instance by merging the default tags with the user provided tags
  mandatory_tags = ({
    application      = var.application
    application_code = var.application_code
    environment      = var.environment
    environment_code = var.environment_code
    project          = var.project
    owner            = var.owner
    app_owner        = var.app_owner
    description      = var.description
  })
}

data "aws_vpc" "this" {
  filter {
    name   = "tag:Name"
    values = [upper(var.required_vpc_name)]
  }
}

resource "aws_security_group" "this" {
  name        = upper("${var.environment}-${var.environment_code}-${var.application_code}-${data.aws_vpc.this.tags["Name"]}-SG")
  description = var.description
  vpc_id      = data.aws_vpc.this.id

  tags = merge(
    var.tags,
    local.mandatory_tags,
    {
      Name = upper("${var.environment}-${var.environment_code}-${var.application_code}-${data.aws_vpc.this.tags["Name"]}-SG")
    },
    {
      attached_vpc_name = data.aws_vpc.this.tags["Name"]
    }
  )
}

resource "aws_vpc_security_group_ingress_rule" "this" {
  for_each = {
    for idx, rule in var.ingress_rules : idx => rule
  }

  security_group_id = aws_security_group.this.id
  ip_protocol       = each.value.protocol
  from_port         = each.value.from_port
  to_port           = each.value.to_port
  cidr_ipv4         = try(each.value.cidr_ipv4, null)
  description       = try(each.value.description, null)
}

resource "aws_vpc_security_group_egress_rule" "this" {
  for_each = {
    for idx, rule in var.egress_rules : idx => rule
  }

  security_group_id = aws_security_group.this.id
  ip_protocol       = each.value.protocol

  from_port = each.value.protocol == "-1" ? null : each.value.from_port
  to_port   = each.value.protocol == "-1" ? null : each.value.to_port

  cidr_ipv4   = try(each.value.cidr_ipv4, null)
  description = try(each.value.description, null)
}