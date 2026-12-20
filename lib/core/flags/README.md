# flags

Switches that turn a feature on, off or into Plus without a new app version.

- `Feature`: every feature that has a switch. Its `code` is the `key` in the
  Supabase table `feature_flags`.
- `featureFlagsProvider`: the only thing widgets ask. `isOn(feature)` is the
  short answer; `accessTo(feature)` also says when it only needs Plus.
- `SavedFlags`: the rows, saved on the phone and asked for once per start.
- `FeatureFlag`: one row and its rule (switch, then app version, then plan).
- `currentPlanProvider` (from the user's profile), `appVersionProvider`: what the
  rule compares with.

Anything missing or unreadable means off. How to switch one: see
`supabase/README.md`.
