import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Scanner;

public class SelectMain3 {
	public static void main(String[] args) throws SQLException {
		
		//실행하면 1: 이름조회 2: 나이(이상)조회
		
		// 1 -> 입력한 이름이 포함된 사람들 정보출력
		// 2 -> 입력한 나이 이상인 사람들 정보출력
		
		Scanner sc = new Scanner(System.in);
		
		Connection con = null;
		PreparedStatement st = null;
		ResultSet rs = null;
		
		System.out.println("1)이름조회\n2)나이조회\n어떤 조회를 원하십니까?");
		int ctr = sc.nextInt();
		
		
		String sql = null;
		
		try {
			System.out.println("연결 성공");
			
			String url = "jdbc:oracle:thin:@192.168.0.57:1521:xe";
			con = DriverManager.getConnection(url, "c##js1004", "js1004");
			
			switch (ctr) {
			case 1:
				System.out.println("검색할 사람?");
				String name = sc.next();
				sql = "select * from student_db where s_name like '%"+name+"%'";
				
				st = con.prepareStatement(sql);
//				st.setString(1, name);
				break;
			case 2:
				sql = "select * from student_db where s_age >= ?";
				System.out.println("검색할 사람?");
				int age = sc.nextInt();
				
				st = con.prepareStatement(sql);
				st.setInt(1, age);
				break;
			}
			
			
			rs = st.executeQuery();	
			
			while (rs.next()) {
				System.out.printf("%d] name = %s age = %d address = %s\n", rs.getInt(1), rs.getString(2), 
						rs.getInt(3), rs.getString(4));
				System.out.println("-----------------------------------");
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
