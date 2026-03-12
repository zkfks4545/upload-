import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.Scanner;

public class DelectMain {
	public static void main(String[] args) throws SQLException {

		Connection con = null;
		PreparedStatement pstmt = null;
		
		Scanner sc = new Scanner(System.in);
		
		try {
			String url = "jdbc:oracle:thin:@192.168.0.57:1521:xe";
			con = DriverManager.getConnection(url, "c##js1004", "js1004");
			System.out.println("연결 성공");
			
			String sql = "delete student_db where s_no = ?";
			
			pstmt = con.prepareStatement(sql);
			
			System.out.println("삭제할 no?");
			int no = sc.nextInt();
			pstmt.setInt(1, no);;
			
			if (pstmt.executeUpdate() == 1) {
				System.out.println("삭제 성공!");
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			pstmt.close();
			con.close();
		}
	}
}
