import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.Scanner;

public class InsertMain {
	public static void main(String[] args) throws SQLException {
		
//		3종 		rs - select
//				CUD - 2종만
		
		Connection con = null;
		PreparedStatement pstmt = null;
		
		Scanner sc = new Scanner(System.in);
		
		try {
			String url = "jdbc:oracle:thin:@192.168.0.57:1521:xe";
			con = DriverManager.getConnection(url, "c##js1004", "js1004");
			System.out.println("연결 성공");
			
			String sql = "insert into student_db values (student_db_seq.nextval, ?, ?, ?)";
			
			pstmt = con.prepareStatement(sql);
			
			System.out.println("이름 : ");
			String name = sc.nextLine();
			System.out.println("나이 : ");
			int age = sc.nextInt();
			System.out.println("주소 : ");
			String add = sc.nextLine();
			
			pstmt.setString(1, name);
			pstmt.setInt(2, age);
			pstmt.setString(3, add);
			
//			rs - excuteQuery() : ResultSet
//			   - excuteUpdate() : int
			
			if (pstmt.executeUpdate() == 1) {
				System.out.println("등록성공!");
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			pstmt.close();
			con.close();
		}
		
		
		
	}
}
