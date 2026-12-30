---
name: run-diagnosis
description: Compare recorded tasks and bindings with the saved definition and assess safe retries.
---

# Workflow run diagnosis

## Check a definition
Read workflow_get and check the inner content's engine_version separately from the saved revision. Missing or older versions need transfer to engine v2. A newer version requires a S.E.E. update. For version 2, parse the content with workflow_parse and inspect readiness findings, command_get, prompt_get and definition_usage where applicable. Check placeholder names against runtime inputs and upstream captured output. Check command availability for the selected folder and explain missing bindings by step ID.

## Diagnose a run
Read execution_get and execution_activity_get. Start at the first causal failure or skipped prerequisite. Identify the recorded command, inputs and exit or store error. Compare the executed revision or captured definition with the current saved one only when both exist. Mark missing historical evidence explicitly. Give the task ID, evidence and the downstream consequence.

## Assess a retry
Inventory completed writes, external calls and artifact-producing tasks. Verify their saved outputs, identify which would repeat on another attempt, and name the earliest task that can safely resume. Return the assessment without launching another execution.
