import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

public class HashCheck {
    public static void main(String[] args) {
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        String raw = "admin123";
        String hash = "$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy";
        System.out.println("Matches exactly? " + encoder.matches(raw, hash));
        
        System.out.println("New hash: " + encoder.encode(raw));
        System.out.println("New hash analyst123: " + encoder.encode("analyst123"));
        System.out.println("New hash viewer123: " + encoder.encode("viewer123"));
    }
}
