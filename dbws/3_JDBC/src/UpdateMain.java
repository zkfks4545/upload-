import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.Scanner;

public class UpdateMain {
	public static void main(String[] args) throws SQLException {
		// 사람 이름 --> 개명
		
		Connection con = null;
		PreparedStatement pstmt = null;
		
		Scanner sc = new Scanner(System.in);
		
		try {
			String url = "jdbc:oracle:thin:@192.168.0.57:1521:xe";
			con = DriverManager.getConnection(url, "c##js1004", "js1004");
			System.out.println("연결 성공");
			
			String sql = "update student_db set s_name = ? where S_NAME = ?";
			
			pstmt = con.prepareStatement(sql);
			
			System.out.println("변경할 이름을 입력해주세요");
			String name = sc.next();
			pstmt.setString(1, name);
			
			System.out.println("이름을 변경할 학생을 선택하세요");
			String st = sc.next();
			pstmt.setString(2, st);
			
//			sql = "update student_db set s_age = ? where s_name = ?";
//			
//			pstmt = con.prepareStatement(sql);
//			
//			System.out.println("나이를 변경할 학생을 선택하세요");
//			st = sc.next();
//			pstmt.setString(2, st);
//			
//			System.out.println("나이를 입력하세요");
//			int age = sc.nextInt();
//			pstmt.setInt(1, age);
			
			if (pstmt.executeUpdate() >= 1) {
				System.out.println("변경 성공!");
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			pstmt.close();
			con.close();
		}
		
	}
}
