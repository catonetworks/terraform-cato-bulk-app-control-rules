# Changelog

## 0.2.0 (2026-12-16)

### Features
- Added brownfield adoption: new `import_from_ids` input (bool, default `false`). When `true`, this module's sections and rules are IMPORTED from their existing Cato ids (read from the export) instead of created, so a tenant that already holds these objects can be adopted. Requires Terraform >= 1.16.0.

### Fixes
- Preserve the export's real "Default Section" `section_id` so it is adopted on import instead of recreated — the synthesized default-section placeholder no longer clobbers it (fixes `sectionNameAlreadyExists` on apply against a tenant that already has the default section).

## 0.1.1 (2026-12-15)

### Fixes
- Fixed move-rule section resolution: main-policy/sectionless rules now resolve to a synthesized default section instead of erroring 'section not found'.

## 0.1.0 (2026-12-15)

### Features
- Added optional input `section_id_to_start_after` (reserved; not yet honored
  for this family — provider move-rule has no section_to_start_after_id attribute).

## 0.0.6 (2026-12-13)

### Fixes
- Handle the "Any application" empty-selector placeholder. An exported application rule can
  carry `application.application = {name: ""}` (empty name, no id), which the provider rejected
  with `'name' must not be empty string in the config rule.application_rule.application.application`.
  The application block is now built once (`local.rule_application`) and only includes single-object
  refs that have a non-empty name or an id; empty placeholders are dropped. A rule with no
  application selector is still deployable when it selects by `applicationActivity` or non-trivial
  `applicationCriteria` (e.g. an "Any application + Any Granular Activity" rule), instead of being
  skipped.

## 0.0.5 (2026-12-07)

### Fixes
- Create every rule at `LAST_IN_POLICY` and let `cato_bulk_app_control_move_rule` own
  all section placement/ordering. Embedding a section id in the per-rule `at`
  (`LAST_IN_SECTION` + ref) made the provider's Update unconditionally issue a MoveRule
  with that frozen ref, so a content-only change to a rule whose ref no longer resolves
  on the target failed with `ruleSectionNotExist`. `LAST_IN_POLICY` also matches how the
  provider hydrates `at` on read, so the `lifecycle { ignore_changes = [at] }` workaround
  is removed.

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
