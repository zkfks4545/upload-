import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.Scanner;

public class DBMain3_insert {
	public static void main(String[] args) throws SQLException {
		// snack 과자 추가하기
		
		// db => 껍데기3종셋트 rs x
		
		Connection con = null;
		PreparedStatement st = null;
		
		Scanner sc = new Scanner(System.in);
		
		System.out.println("과자명 : ");
		String name = sc.next();
		System.out.println("회사명 : ");
		String com = sc.next();
		System.out.println("중량 : ");
		double weight = sc.nextDouble();
		System.out.println("가격 : ");
		int price = sc.nextInt();
		
		String url = "jdbc:oracle:thin:@192.168.0.57:1521:xe";
		
		try {
			con = DriverManager.getConnection(url, "c##js1004", "js1004");
			
//			String sql = "insert into snack values (snack_seq.nextval,'"+ name + "','" 
//			+ com + "'," + weight + "," + price + ",sysdate)";
			
			String sql = "insert into snack values (snack_seq.nextval,?, ?, ?, ?, sysdate)";
			
			st = con.prepareStatement(sql);
			System.out.println(sql);
			
			st.setString(1, name);
			st.setString(2, com);
			st.setDouble(3, weight);
			st.setInt(4, price);
			
			int row = st.executeUpdate();
			if (row == 1) {
				System.out.println("등록성공");
			}
			
			
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			st.close();
			con.close();
		}
	}
}
