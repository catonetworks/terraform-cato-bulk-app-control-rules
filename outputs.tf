output "deployment_summary" {
  description = "Counts of managed Application Control objects."
  value = {
    sections = length(cato_application_control_section.sections)
    rules    = length(cato_application_control_rule.rules)
  }
}

output "section_ids" {
  description = "Map of section name to section id."
  value       = { for name, s in cato_application_control_section.sections : name => s.id }
}

output "rule_ids" {
  description = "Map of rule name to rule id."
  value       = { for name, r in cato_application_control_rule.rules : name => r.id }
}

# Ordering rows the move resource cannot address (section_name "" - rules at
# the policy root). Their order is creation order. Informational only.
output "unordered_rules" {
  description = "rules_in_sections rows excluded from cato_bulk_app_control_move_rule (no managed section to order within)."
  value       = local.unordered_rules_data
}

output "skipped_rules" {
  description = "Rules NOT created because their application selection (applicationType/applicationCriteria) has no provider surface -- creating them would silently broaden scope. Map of rule name => reason."
  value       = local.skipped_rules
}
