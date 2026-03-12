import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class DBMain {
	public static void main(String[] args) {
//		DB -> Snack
		
//		java로 뽑아내기
		
//		껍데기 3신기 - con, st, rs
		
		String url = "jdbc:oracle:thin:@192.168.0.57:1521:XE";
		try {
			Connection con = DriverManager.getConnection(url, "c##js1004", "js1004");
			System.out.println("hello database");
			
			Statement st = con.createStatement();
			
			ResultSet rs = st.executeQuery("select * from snack");
			
			rs.next();
			
			System.out.println(rs.getString("s_name"));
			System.out.println(rs.getInt(5));
			
			while (rs.next()) {
				int no = rs.getInt(1);
				String name = rs.getString("s_name");
				System.out.printf("%d] %s - %d\n", no, name, rs.getInt("s_price"));
				System.out.println("---------------------");
			}
			
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
}
