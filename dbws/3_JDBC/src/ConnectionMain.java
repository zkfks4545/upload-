import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConnectionMain {
	public static void main(String[] args) throws SQLException {
		
		String url = "jdbc:oracle:thin:@192.168.0.57:1521:xe";
		
		Connection con = DriverManager.getConnection(url, "c##js1004", "js1004");
		System.out.println("연결 성공");
		String sql = "insert into db_test values (db_test_seq.nextval, ?, ?)";
		
		
	}
}
