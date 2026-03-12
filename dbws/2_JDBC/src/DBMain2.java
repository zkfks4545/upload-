import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

public class DBMain2 {
	public static void main(String[] args) {
//		3종셋트 select 
		
		Connection con = null;
		Statement st = null;
		ResultSet rs = null;
		String url = "jdbc:oracle:thin:@192.168.0.57:1521:XE";
		try {
			con = DriverManager.getConnection(url, "c##js1004", "js1004");
			System.out.println("hello database");
			
			st = con.createStatement();
			
			rs = st.executeQuery("select * from db_test");
			
			rs.next();
			
			System.out.println(rs.getString("d_name"));
			
			while (rs.next()) {
				int no = rs.getInt(1);
				String name = rs.getString(2);
				int age = rs.getInt(3);
				System.out.printf("%d] %s - %d\n", no, name, age);
				System.out.println("---------------------");
			}
			
			
			
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} finally {
			try {
				rs.close();
				st.close();
				con.close();
			} catch (Exception e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		}
	}
}
