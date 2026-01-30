output "opslevel_service_id" {
  description = "OpsLevel service ID for comment-service."
  value       = opslevel_service.comment_service.id
}

output "opslevel_service_alias" {
  description = "OpsLevel service alias for comment-service."
  value       = opslevel_service.comment_service.alias
}

output "opslevel_team_alias" {
  description = "OpsLevel team alias for the comment service team."
  value       = opslevel_team.comment_service.alias
}
