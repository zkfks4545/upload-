import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Scanner;

public class SelectMain2 {
	public static void main(String[] args) throws SQLException {
		
		Scanner sc = new Scanner(System.in);
		
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;
		
		System.out.println("검색할 사람?");
		String name = sc.nextLine();
		
//		String sql = "select * from student_db where s_name like '%"+name+"%'";
		
		try {
			String url = "jdbc:oracle:thin:@192.168.0.57:1521:xe";
			con = DriverManager.getConnection(url, "c##js1004", "js1004");
			System.out.println("연결 성공");
			String sql = "select * from student_db where s_name = ?";
			st = con.prepareStatement(sql);
			st.setString(1, name);
			
			rs = st.executeQuery();
//			String sql = "insert into db_test values (db_test_seq.nextval, ?, ?)";			
			
			while (rs.next()) {
				System.out.println(rs.getString(2));
				System.out.println(rs.getString(3));
				System.out.println(rs.getString(4));
				System.out.println("--------------------------");
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			rs.close();
			st.close();
			con.close();
		}
		
	}
}
