public interface ProductService {
    boolean exists(String productId);
    double getPrice(String productId);
}
