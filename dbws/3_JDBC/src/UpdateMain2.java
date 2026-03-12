import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Scanner;

public class UpdateMain2 {
	public static void main(String[] args) throws SQLException {
		
		// 리스트업 (전체조회)
		
		// 사람 no --> 나이변경
		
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
			
			System.out.println("asdf");
			
			while (rs.next()) {
				System.out.printf("%d] name = [%s] age = %d address = %s\n", rs.getInt(1), rs.getString(2), 
						rs.getInt(3), rs.getString(4));
				System.out.println("-----------------------------------");
			}
			
			sql = "update student_db set s_age = ? where s_no = ?";
			pstmt = con.prepareStatement(sql);
			
			System.out.println("나이를 변경할 학생을 선택하세요");
			int st = sc.nextInt();
			pstmt.setInt(2, st);
			
			System.out.println("나이를 입력하세요");
			int age = sc.nextInt();
			pstmt.setInt(1, age);
			
			if (pstmt.executeUpdate() == 1) {
				System.out.println("수정완료!");
				sql = "select * from student_db where s_no = "+st;
				pstmt = con.prepareStatement(sql);
				
//				sql = "select * from student_db where s_no = ?";
//				pstmt = con.prepareStatement(sql);
//				pstmt.setInt(1, st);
				
				rs = pstmt.executeQuery();
				rs.next();
				System.out.println(rs.getString("s_name")
						+"님의 나이가 "+age+"세로 변경 되었습니다!");
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			rs.close();
			pstmt.close();
			con.close();
		}
		
	}
}
