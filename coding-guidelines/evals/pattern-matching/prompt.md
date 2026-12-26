---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

Implement `getVolume` for all `Shape`s

```java
sealed interface Shape { }
record Box(double length, double width, double height) implements Shape { }
record Ball(double radius) implements Shape { }
record Cylinder(double height, double radius) implements Shape { }
```
