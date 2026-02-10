output "opslevel_component_id" {
  description = "OpsLevel component ID for comment-service."
  value       = opslevel_component.comment_component.id
}

output "opslevel_component_alias" {
  description = "OpsLevel component alias for comment-service."
  value       = opslevel_component.comment_component.alias
}

output "opslevel_team_alias" {
  description = "OpsLevel team alias for the comment component team."
  value       = opslevel_team.comment_service.alias
}
