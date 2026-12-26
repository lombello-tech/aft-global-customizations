# Runs in every account AFT vends. AFT generates the provider and the backend.

data "aws_ssm_parameter" "foundation" {
  name = "/aft/account-request/custom-fields/foundation"
}

module "account" {
  source = "git::https://github.com/lombello-tech/lombello-foundation.git//modules/vended-account?ref=02f3f2ceadcb3e2e0bf39a3d6098e43a8c844b3b"

  # Not a secret: everyone who can read the request repository sees the same text.
  configuration = jsondecode(nonsensitive(data.aws_ssm_parameter.foundation.value))
}

output "account" {
  description = "Shown in the AFT pipeline log."
  value = {
    transit_gateway_attachment_id = module.account.transit_gateway_attachment_id
    vpc_id                        = module.account.vpc_id
    controls                      = module.account.controls
  }
}
