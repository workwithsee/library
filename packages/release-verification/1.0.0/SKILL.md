---
name: release-verification
description: Verify candidate identity, published bytes and compatibility across an explicit upgrade pair.
---

# Release verification

## Verify artifact identity
Read the artifact-digest command definition and use its executable and arguments for the local or downloaded artifact. Use the selected project's verification procedure. Record platform, version, artifact path, byte length, SHA-256 and the signer or trusted key used. Verify the signature against the trusted project identity when signing applies. Capture the actual verifier result. If the required digest, trusted key or signature is unavailable, mark that claim unverified.

## Inspect a candidate
Pin source revisions in every selected repository. Inspect the candidate metadata and artifact identity. Read the selected quality execution and record its scope and exact revision. Report mismatches or missing provenance.

## Verify a publication
Read the specified manifest for the requested channel and platform. Verify its signature if applicable, follow its exact artifact reference, and compare the downloaded bytes and version to the candidate evidence. Capture the manifest revision, resolved artifact reference, digest and signer. A matching download establishes byte identity only.

## Verify an upgrade
Resolve the requested old and new versions and the project's actual upgrade procedure. Use an isolated disposable copy of the selected fixture and keep all writes and launches inside that environment. Capture the baseline semantic inventory (record IDs and content, folder IDs, settings and installed package versions), upgrade the copy, reopen it with the target reader, and compare it against the baseline and expected migrations. Record the launch or read result, differences, and cleanup of the disposable copy. If isolation or the requested versions cannot be established, return the missing prerequisite.

## Explain an upgrade difference
Compare the supplied before and after values at the same record ID or file location. Read the expected migration for the stated versions. Classify each difference as expected, unexpected or unverified and cite the evidence for that conclusion. Return a focused verification step for unresolved differences.
