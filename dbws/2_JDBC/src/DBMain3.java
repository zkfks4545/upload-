import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Scanner;

public class DBMain3 {
	public static void main(String[] args) {
		// db => 3종셋트
						// db_test
		// select (R) - cs
		// insert (c)	/ update(U), delete(D) - rs불필요
//												결과가 없어서
		// st.executeQuery() => rs
		// st.executeUpdate() = ??
		
		Scanner sc = new Scanner(System.in);
		
		String url = "jdbc:oracle:thin:@192.168.0.57:1521:xe";
		String sql = "insert into db_test values (db_test_seq.nextval, ?, ?)";
		
		Connection con = null;
		PreparedStatement st = null;
		try {
			
			con = DriverManager.getConnection(url, "c##js1004", "js1004");
			System.out.println("success");
			
			st = con.prepareStatement(sql);
			
			System.out.println("이름 : ");
			String name = sc.next();
			System.out.println("나이 : ");
			int age = sc.nextInt();
			// 물음표 채우기
			st.setString(1, name);
			st.setInt(2, age);
			
			int row = st.executeUpdate(sql);
			if (row == 1) {
				System.out.println("등록성공");
			}

			
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} finally {
			try {
//				사용 역순으로 닫아주기
				st.close();
				con.close();
			} catch (Exception e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		}
		
		
		
		
	}
}
