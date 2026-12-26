public interface UserService {
    boolean exists(String userId);
    String getCurrentUserId();
}
