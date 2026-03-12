import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.Map;
import java.util.Scanner;

public class UpdateMain4 {
	public static void main(String[] args) throws SQLException {
		
		// s를 입력하면 이름에 포함된 사람들의 나이를 받아서 출력
		
		String url = "jdbc:oracle:thin:@192.168.0.57:1521:xe";

		Connection con = null;
		PreparedStatement pstmt = null;

		Scanner sc = new Scanner(System.in);	
		try {
			con = DriverManager.getConnection(url, "c##js1004", "js1004");
			System.out.println("연결 성공");
			String sql = "update student_db set s_age = ? where s_name like '%'||?||'%'";
			
			
			System.out.println("검색할 이름을 입력(포함)");
			String name = sc.next();
			
			System.out.println("변경할 나이를 입력하세요");
			int age = sc.nextInt();
			
			
			pstmt = con.prepareStatement(sql);
			pstmt.setInt(1, age);
			pstmt.setString(2, name);
			
			if (pstmt.executeUpdate() >= 1) {
				System.out.println("수정완료!");
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			pstmt.close();
			con.close();
		}
		
	}
}
