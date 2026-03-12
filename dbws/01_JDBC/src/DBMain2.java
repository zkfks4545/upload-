
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

public class DBMain2 {
	public static void main(String[] args) {
		// db => 껍데기 3종셋트
			// Interface	con, st, rs
		
		String url = "jdbc:oracle:thin:@192.168.0.57:1521:xe";
		String sql = "select * from snack";
		
		try {
			Connection con = DriverManager.getConnection(url, "c##js1004", "js1004");
			System.out.println("연결");
			
			Statement st = con.createStatement();
			ResultSet rs = st.executeQuery(sql);

			while(rs.next()) {
				
				System.out.println(rs.getString("s_name"));
				System.out.println(rs.getString(5));
				System.out.println("----------------------------------");
			}
			
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		
	}
}