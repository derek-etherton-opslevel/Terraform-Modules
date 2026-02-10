# Comment Component - Demonstrative Terraform with OpsLevel
# https://github.com/OpsLevel/terraform-provider-opslevel
# Provider docs: https://registry.terraform.io/providers/OpsLevel/opslevel/latest/docs

terraform {
  required_version = ">= 1.7.0"

  required_providers {
    opslevel = {
      source  = "OpsLevel/opslevel"
      version = "~> 1.0"
    }
  }
}

provider "opslevel" {
  # api_token set via OPSLEVEL_API_TOKEN env var in practice
  api_token = var.opslevel_api_token
}

# ------------------------------------------------------------------------------
# Team ownership
# ------------------------------------------------------------------------------

resource "opslevel_team" "comment_service" {
  name            = "Comment Service Team"
  alias           = "comment-service-team"
  responsibilities = "Owns the comment-service: APIs, storage, and moderation tooling."

  member {
    email = "comment-team-lead@example.com"
    role  = "manager"
  }
  member {
    email = "comment-dev@example.com"
    role  = "contributor"
  }
}

# ------------------------------------------------------------------------------
# Component definition in OpsLevel
# ------------------------------------------------------------------------------

resource "opslevel_component" "comment_component" {
  name        = "comment-service"
  description = "Comment and reply API and storage for the platform."
  framework   = "custom"
  language    = "go"

  lifecycle_alias = "production"
  tier_alias     = "tier_2"
  owner          = opslevel_team.comment_service.alias

  tags = [
    "environment:production",
    "domain:user-experience",
  ]
}

# ------------------------------------------------------------------------------
# Rubric references (data lookups - adjust filter values for your account)
# ------------------------------------------------------------------------------

data "opslevel_rubric_category" "reliability" {
  filter {
    field = "name"
    value = "Reliability"
  }
}

data "opslevel_rubric_level" "silver" {
  filter {
    field = "name"
    value = "Silver"
  }
}

# ------------------------------------------------------------------------------
# Filter for checks (e.g. target this component)
# ------------------------------------------------------------------------------

resource "opslevel_filter" "comment_service" {
  name       = "comment-service"
  connective = "and"

  predicate {
    key   = "service_tier"
    type  = "equals"
    value = "tier_2"
  }
}

# ------------------------------------------------------------------------------
# Example check: repository integrated
# ------------------------------------------------------------------------------

resource "opslevel_check_repository_integrated" "comment_service" {
  name     = "comment-service-repo-linked"
  enabled  = true
  category = data.opslevel_rubric_category.reliability.id
  level    = data.opslevel_rubric_level.silver.id
  owner    = opslevel_team.comment_service.id
  filter   = opslevel_filter.comment_service.id
  notes    = "Comment component must have its repo linked in OpsLevel."
}
