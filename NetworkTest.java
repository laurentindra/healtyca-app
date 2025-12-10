import java.net.HttpURLConnection;
import java.net.URL;

public class NetworkTest {
    public static void main(String[] args) {
        String targetUrl = "https://dl.google.com/dl/android/maven2/org/jetbrains/kotlin/kotlin-stdlib/2.2.20/kotlin-stdlib-2.2.20.pom";
        System.out.println("Testing connection to: " + targetUrl);
        try {
            URL url = new URL(targetUrl);
            HttpURLConnection connection = (HttpURLConnection) url.openConnection();
            connection.setRequestMethod("HEAD");
            int responseCode = connection.getResponseCode();
            System.out.println("Response Code: " + responseCode);
            if (responseCode == 200) {
                System.out.println("SUCCESS: Connection established.");
            } else {
                System.out.println("FAILURE: Server returned " + responseCode);
            }
        } catch (Exception e) {
            System.out.println("EXCEPTION: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
