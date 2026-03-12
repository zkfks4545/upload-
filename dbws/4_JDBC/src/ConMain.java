import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Scanner;

public class ConMain {
	public static void main(String[] args) throws SQLException {
		String url = "jdbc:oracle:thin:@192.168.0.57:1521:xe";

		Connection con = DriverManager.getConnection(url, "c##js1004", "js1004");
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		Scanner sc = new Scanner(System.in);
		
		try {
			System.out.println("연결 성공");
			
			String sql = "select * from student_db where s_name like '%||?||%'";
			pstmt = con.prepareStatement(sql);
			rs = pstmt.executeQuery();
			
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			rs.close();
			pstmt.close();
			con.close();
		}
	}
}
