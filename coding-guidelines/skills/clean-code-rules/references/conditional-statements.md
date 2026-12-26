# Conditional statements

Rules for conditionals: `if`/`else`, ternaries, guard clauses, pattern matching.

## Early returns with `if`
When you write a `if`, always check the case that leads to an early return in the function.

### Example
```ts
// good
function inviteUserToEvent(user: User, event: Event): void {
    if (user.age < 18) {
        log.warn("Not adding underage user");
        return;
    }
    
    log.info("Adding user to event");
    event.addUser(user);
}

//bad
function inviteUserToEvent(user: User, event: Event): void {
    if (user.age >= 18) {
        log.info("Adding user to event");
        event.addUser(user);
        event.update();
        return;
    } else {
        log.warn("Not adding underage user");
    }
}
```

## Ternary operator
Ternary operator is a valid choice for simple true false decisions used in return statements or for initializing a variable directly.

### Avoid `else`
Avoid writing `else` cases. Depending on the programming language, write the code so that using `if`, ternaries or pattern matching avoids `else`. 

## Pattern matching
When the programming language provides it, use pattern matching when possible. All features of pattern matching are recommended.
