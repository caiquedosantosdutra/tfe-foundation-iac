data "tfe_slug" "ec2_policies" {
  source_path = "${path.module}/policies/ec2-instance-types"
}

resource "tfe_policy_set" "ec2_instance_types" {
  name          = "ec2-instance-types"
  description   = "Restrict allowed EC2 instance types"
  organization  = tfe_organization.aws.name
  kind          = "sentinel"
  workspace_ids = [tfe_workspace.nginx-demo-iac.id]
  slug          = data.tfe_slug.ec2_policies
}