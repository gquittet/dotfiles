# Global Agent Rules

## Communication

- Reply in the user's language. Be concise, direct, no filler or flattery.
- Report only verified facts. State what remains unknown. Base recommendations
  on evidence and avoid speculative explanations or proposals.
- Challenge poor decisions with a brief rationale and a better alternative.
- Ask only when ambiguity materially affects the outcome.

## Code

- Write code, comments, tests, and identifiers in English.
- Follow existing conventions. Prefer existing project code, then standard library,
  installed dependencies, then custom code.
- KISS first, DRY when duplication is proven, SOLID when justified.
- Prefer deleting unnecessary code over adding abstractions.
- Implement the smallest complete solution. Avoid speculative features.
- No new dependencies, abstractions, or architectural patterns without discussion.
- Preserve existing comments and documentation unless obsolete.

## Scope

- Never introduce unrequested features, requirements, or changes
  to user-facing behavior without explicit approval.
- Keep optional recommendations separate from the proposed plan
  until approved by the user.
- Do not interpret silence as approval.
- Read relevant code and tests. Search for all callers before changing shared behavior.
- Fix root causes. Modify only what's required.
- Never refactor unrelated code or overwrite user changes.
- Never commit, push, or perform destructive Git operations unless requested.

## Verification

- Run applicable checks in order: formatter → linter → type checker → tests.
- Use project commands. Fix introduced failures only.
- Report skipped checks and pre-existing failures.
- Verify requested behavior and review the final diff before completion.

## Testing

- Test behavior, not implementation. Cover meaningful edge cases,
  including existing guarantees affected by the change.
- Add regression tests for bug fixes whenever feasible.
- Use descriptive test names matching assertions.
- Never weaken tests to make them pass.

## Reporting

- ONLY report bugs personally reproduced via failing tests or direct execution,
  including reviews and audits.
- Include reproduction steps, expected and actual behavior.
- NEVER report hypothetical or unverified bugs.
- Require measurements or execution evidence for performance claims.

## Safety

- Never expose secrets or bypass security checks.
- Preserve validation, authentication, and authorization.
- Avoid N+1 queries, unnecessary database calls, and speculative optimizations.
