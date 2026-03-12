import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.Map;
import java.util.Scanner;

public class BMIMain {
	public static void main(String[] args) throws SQLException {
		// 이름, 키, 체중, bmi지수, 건강상태
		// db구축, CR

		// 1.조회(검사받은 인원 조회), 2.검사실시
		String url = "jdbc:oracle:thin:@192.168.0.57:1521:xe";

		Connection con = DriverManager.getConnection(url, "c##js1004", "js1004");
		PreparedStatement pstmt = null;
		ResultSet rs = null;

		Scanner sc = new Scanner(System.in);
		String sql = "select * from BMI_test";
		pstmt = con.prepareStatement(sql);
		rs = pstmt.executeQuery();

		double calHeight, calWeight;
		double BMI;
		String checkfat = "404";

		try {
			loop:
			while (true) {
				System.out.println("0:인원추가 1:검사인원출력 2:검사실시 3:종료");
				int key = sc.nextInt();

				switch (key) {
				case 0:
					String addUrl = "insert into BMI_test values (BMI_db_seq.nextval, ?, ?, ?, ?)";

					pstmt = con.prepareStatement(addUrl);
					rs.next();

					System.out.println("추가할 인원의 이름 : ");
					String name = sc.next();
					System.out.println("키(cm): ");
					double height = sc.nextDouble();
					System.out.println("체중(kg): ");
					double weight = sc.nextDouble();

					calHeight = (height / 100);
					calWeight = weight;
					BMI = (calWeight / (calHeight * calHeight));

					checkfat = BMI < 18.5 ? "저체중"
							: BMI < 23 ? "정상체중" : BMI < 25 ? "과체중" : BMI < 30 ? "1단계비만" : BMI < 35 ? "2단계비만" : "3단계비만";

					pstmt.setString(1, name);
					pstmt.setDouble(2, height);
					pstmt.setDouble(3, weight);
					pstmt.setString(4, checkfat);

					if (pstmt.executeUpdate() >= 1) {
						System.out.println("등록성공!");
					}
					break;
				case 1:
					sql = "select * from BMI_test";
					pstmt = con.prepareStatement(sql);
					rs = pstmt.executeQuery();

					while (rs.next()) {
						System.out.println("----------------------------------------------");
						System.out.printf("%d]%s - %.1fcm %.1fkg bmi지수 %.1f %s입니다.\n", rs.getInt(1), rs.getString(2),
								rs.getDouble(3), rs.getDouble(4), (rs.getDouble(4)/((rs.getDouble(3)/100)*(rs.getDouble(3)/100))), rs.getString(5));
						System.out.println("==============================================");
					}
					break;
				case 2:
					System.out.println("검사를 실시할 인원의 no를 입력해주십시오");
					int st = sc.nextInt();

					String bmisql = "select  * from BMI_test where b_no =" + st;
					pstmt = con.prepareStatement(bmisql);
//				pstmt.setInt(1, st);
					rs = pstmt.executeQuery();
					rs.next();

					String nametag = rs.getString("b_name");

					calHeight = rs.getDouble(3) / 100;
					calWeight = rs.getDouble(4);
					BMI = (calWeight / (calHeight * calHeight));

					checkfat = BMI < 18.5 ? "저체중"
							: BMI < 23 ? "정상체중" : BMI < 25 ? "과체중" : BMI < 30 ? "1단계비만" : BMI < 35 ? "2단계비만" : "3단계비만";
					System.out.printf("%s님은 BMI지수 %.1f   %s 입니다.", nametag, BMI, checkfat);

					break;
				case 3:
					System.out.println("---종료합니다---");
					break loop;
				}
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
