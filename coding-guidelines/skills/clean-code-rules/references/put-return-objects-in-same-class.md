# Put return objects in the same class
When a method returns an object whose type exists only to carry that method's result, declare that type inside the same class as the method. Do not create a separate file for it.

## Example
```java
// good
public class OrderService {
    public record OrderSummary(int itemCount, BigDecimal total) {}

    public OrderSummary summarize(Order order) {
        return new OrderSummary(order.items().size(), order.total());
    }
}

// bad: OrderSummary.java
public record OrderSummary(int itemCount, BigDecimal total) {}

// bad: OrderService.java
public class OrderService {
    public OrderSummary summarize(Order order) {
        return new OrderSummary(order.items().size(), order.total());
    }
}
```