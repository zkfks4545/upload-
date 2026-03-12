import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Scanner;

public class DelectMain3 {
	public static void main(String[] args) throws SQLException {
		//삭제하는건 좋은데 
		//누구를 지울 수 있는지 리스트업
		
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		Scanner sc = new Scanner(System.in);
		
		try {
			String url = "jdbc:oracle:thin:@192.168.0.57:1521:xe";
			con = DriverManager.getConnection(url, "c##js1004", "js1004");
			System.out.println("연결 성공");
			
			String sql = "select * from student_db order by s_no";
			
			pstmt = con.prepareStatement(sql);
			
			rs = pstmt.executeQuery();
			
			while (rs.next()) {
				System.out.printf("%d] name = [%s] age = %d address = %s\n", rs.getInt(1), rs.getString(2), 
						rs.getInt(3), rs.getString(4));
				System.out.println("-----------------------------------");
			}
			
			sql = "delete student_db where s_no = ?";
			pstmt = con.prepareStatement(sql);
			
			System.out.println("삭제할 번호?");
			int no = sc.nextInt();
			pstmt.setInt(1, no);
			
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
