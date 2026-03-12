import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.Map;
import java.util.Scanner;

public class UpdateMain3 {
	public static void main(String[] args) throws SQLException {
		
		// 리스트업 (전체조회)
		
		// 사람 이름 --> 개명
		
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
			
			Map<Integer, String> map = new HashMap<Integer, String>();
			
			
			while (rs.next()) {
				int id = rs.getInt(1);
				String name = rs.getString(2);
				System.out.printf("%d] name = [%s] age = %d address = %s\n", id, name, 
						rs.getInt(3), rs.getString(4));
				map.put(id, name);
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
				
				System.out.println(map.get(st)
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
