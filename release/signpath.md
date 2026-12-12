# Windows signing with SignPath Foundation

The [package workflow](../.github/workflows/package-check.yml) keeps producing unsigned drafts until signing is enabled. Ordinary package checks never request a signature.

## One-time setup after Foundation approval

1. Follow [SignPath’s GitHub instructions](https://docs.signpath.io/trusted-build-systems/github). Grant the SignPath GitHub App access to TruckCraft only. Restrict signing to this repository, the package workflow and the default branch. Require manual approval for every release and give the CI token submission rights only.
2. Configure the default artifact configuration for a ZIP containing only `TruckCraft.exe` at its root. Require Authenticode signing with a timestamp and enforce the TruckCraft product name and matching release version metadata. Confirm the publisher common name is `SignPath Foundation`.
3. In repository Settings → Secrets and variables → Actions, store the submitter token as the secret `SIGNPATH_API_TOKEN`. Add repository variables `SIGNPATH_ORGANIZATION_ID`, `SIGNPATH_PROJECT_SLUG` and `SIGNPATH_SIGNING_POLICY_SLUG` from the approved project.
4. Confirm the maintainer roles and privacy statement in the [Code signing policy](../README.md#code-signing-policy). Replace the pending status when approved with “Free code signing provided by [SignPath.io](https://signpath.io/), certificate by [SignPath Foundation](https://signpath.org/)”.
5. Set the repository variable `SIGNPATH_ENABLED` to `true` last. Leaving it unset or setting it to `false` allows unsigned drafts.

## Each release

Run the package workflow from the default branch with draft creation selected. Review the commit, workflow run and artifact in SignPath before approving within one hour. Rejection, timeout or failed verification blocks the draft when signing is enabled.

Download the draft executable and check its Digital Signatures tab and SHA-256 against the workflow log. Scan and smoke-test the final binary. Generate the [Ed25519 update metadata](README.md#sign-a-windows-update) from this exact download before publication. Do not sign the executable again.
