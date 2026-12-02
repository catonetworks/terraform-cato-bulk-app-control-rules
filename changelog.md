# Changelog

## 0.0.4 (2026-12-01)

### Fixes
- Map `policy_data_control_enabled` (bool) to the provider's `data_control_enabled`
  `"ENABLED"`/`"DISABLED"` enum. Provider `>= 2.0.1` rejects a bool, which broke
  `plan`/`apply` whenever `policy_enabled` was set.

## 0.0.3 (2026-12-01)

### Fixes
- Align the bulk move resource with the published Cato provider: renamed
  `cato_bulk_apc_move_rule` to `cato_bulk_app_control_move_rule` — the type
  registered by provider `>= 2.0.1`. The abbreviated name was never published,
  so `terraform plan` failed with "provider does not support resource type".
- Require the Cato provider `>= 2.0.1` (was `>= 2.0.0`; the renamed resources
  are not registered in 2.0.0).

## 0.0.2 (2026-11-24)

### Changes
- Require the Cato provider `>= 2.0.0` (now GA on the Terraform Registry).
- README: replaced the early-access/beta provider notice with a GA notice.

## 0.0.1 (2026-11-04)

### Features
- Initial release: bulk management of Application Control (CASB —
  applicationControl) rules & sections from a catocli JSON export, with
  name-keyed state addressing.
- Added `allow_empty_policy` safety guard — planning fails when the policy
  JSON contains 0 rules unless explicitly allowed, protecting against
  truncated or wrong-tenant exports mass-destroying a live policy.
- README: brownfield import documentation covers two options — native
  Terraform `import` blocks (recommended, declarative/previewable) and the
  `catocli import apc_rules_to_tf` imperative alternative.
