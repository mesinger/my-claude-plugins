---
name: clean-code-rules
description: Personal coding rules. Use when writing, editing, or reviewing code.
---

# Clean code rules
How code is written. Each topic lives in its own reference file under `references/`.

## Steps
1. **Load reference.** Read every reference file in full.
2. **Apply every rule.** Write the code so it satisfies each rule in each loaded file.
3. **Verify.** After writing the code, check that you followed all rules.

## References
All code examples are written in TypeScript, Java or Kotlin but apply to all programming languages.  

### MUST reads
These must be read
- `references/no-comments.md`: comments, the code has or would gain a comment.
- `references/conditional-statements.md`: conditionals, `if`/`else`, ternaries, guard clauses, pattern matching.
- `references/type-inference.md`: use type inference when possible.
- `references/test-driven-development.md`: always write tests.
- `references/put-return-objects-in-same-class.md`: declare a method's result type in the same class as the method.
- `references/inline-json-payload.md`: JSON payload classes are private nested classes of the class that deserializes them.

### Programming Language specific reads
These must only be read when you work in that particular programming language.
- `references/java-rules.md`: when you write java code.
