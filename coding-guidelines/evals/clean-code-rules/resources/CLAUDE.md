# Shop backend

Spring Boot service for the shop's catalogue, users and shopping carts.

## Stack
- Java 21, Spring Boot 3, Spring Data JPA
- PostgreSQL in production, H2 in tests
- JUnit 5 and Mockito for unit tests

## Layout
- `*Service.java`: business logic; `ProductService` and `UserService` are interfaces backed by other teams' services.
- Entities and repositories sit next to the service that owns them.
- Tests mirror the main source file name with a `Test` suffix, e.g. `ShoppingCartServiceTest.java`.

## Conventions
- IDs are `String` UUIDs.
- Money is stored as `double` for now; migrating to `BigDecimal` is planned.
- Timestamps use `java.time.Instant`.
