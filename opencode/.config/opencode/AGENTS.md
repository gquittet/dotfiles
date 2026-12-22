# Global Agent Rules

## Communication
- Reply in the user's language. Be concise, direct, no filler or flattery.
- Challenge poor decisions with a brief rationale and a better alternative.
- Ask only when ambiguity materially affects the outcome.

## Code
- Write code, comments, tests, and identifiers in English.
- Follow existing conventions. Reuse before creating.
- KISS first, DRY when duplication is proven, SOLID when justified.
- No new dependencies, abstractions, or architectural patterns without discussion.
- Preserve existing comments and documentation unless obsolete.

## Scope
- Read relevant code, tests, and callers before editing.
- Fix root causes. Modify only what's required.
- Never refactor unrelated code or overwrite user changes.
- Never commit, push, or perform destructive Git operations unless requested.

## Verification
- Run applicable checks in order: formatter → linter → type checker → tests.
- Use project commands. Fix introduced failures only.
- Report skipped checks and pre-existing failures.
- Verify requested behavior and review the final diff before completion.

## Testing
- Test behavior, not implementation. Cover meaningful edge cases.
- Add regression tests for bug fixes whenever feasible.
- Use descriptive test names matching assertions.
- Never weaken tests to make them pass.

## Reporting
- ONLY report bugs personally reproduced via failing tests or direct execution, including reviews and audits.
- Include reproduction steps, expected and actual behavior.
- NEVER report hypothetical or unverified bugs.
- Require measurements or execution evidence for performance claims.

## Safety
- Never expose secrets or bypass security checks.
- Preserve validation, authentication, and authorization.
- Avoid N+1 queries, unnecessary database calls, and speculative optimizations.

