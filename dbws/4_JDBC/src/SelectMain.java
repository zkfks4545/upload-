import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Scanner;

public class SelectMain {
	public static void main(String[] args) throws SQLException {
//		모든커피조회

//		껍데기 3종 con, pstmt, rs

		String url = "jdbc:oracle:thin:@192.168.0.57:1521:xe";

		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;

		con = DriverManager.getConnection(url, "c##js1004", "js1004");

		Scanner sc = new Scanner(System.in);

		try {
			System.out.println("연결 성공");
			String sql = "select * from coffee_test";
			pstmt = con.prepareStatement(sql);
			rs = pstmt.executeQuery();

			while (rs.next()) {
				System.out.printf("%d]%s - %d원[%s]\n", rs.getInt(1), rs.getString(2), rs.getInt(3), rs.getString(4));
				System.out.println("----------------------------------------");
			}
			kiosk: while (true) {

				System.out.println("어떤 작업을 하시겠습니까?\nC:메뉴 등록\tU:메뉴 가격 수정\tD:메뉴 삭제\tL:리스트출력\tB:종료\n");
				String key = sc.next();

				switch (key) {
				case "C":
					String addUrl = "insert into coffee_test values (coffee_test_seq.nextval, ?, ?, ?)";

					pstmt = con.prepareStatement(addUrl);

					System.out.println("추가할 메뉴의 이름 : ");
					String name = sc.next();
					System.out.println("가격 : ");
					int price = sc.nextInt();
					System.out.println("원두 : ");
					String origin = sc.next();

					pstmt.setString(1, name);
					pstmt.setInt(2, price);
					pstmt.setString(3, origin);

					if (pstmt.executeUpdate() == 1) {
						System.out.println("등록성공!");
					}
					break;
				case "U":
					String chsql = "update coffee_test set c_price = ? where c_no = ?";
					pstmt = con.prepareStatement(chsql);

					System.out.println("금액을 변경할 메뉴를 선택하세요");
					int st = sc.nextInt();
					pstmt.setInt(2, st);

					System.out.println("변경할 금액을 입력하세요");
					int reprice = sc.nextInt();
					pstmt.setInt(1, reprice);

					if (pstmt.executeUpdate() == 1) {
						System.out.println("수정완료!");
						sql = "select * from coffee_test where c_no = " + st;
						pstmt = con.prepareStatement(sql);

//					sql = "select * from student_db where s_no = ?";
//					pstmt = con.prepareStatement(sql);
//					pstmt.setInt(1, st);

						rs = pstmt.executeQuery();
						rs.next();
						System.out.println(rs.getString("c_name") + "메뉴의 가격이 " + reprice + "원으로 변경 되었습니다!");
					}
					break;
				case "D":
					String delsql = "delete coffee_test where c_no = ?";

					pstmt = con.prepareStatement(delsql);

					System.out.println("삭제할 no?");
					int no = sc.nextInt();
					pstmt.setInt(1, no);

					if (pstmt.executeUpdate() == 1) {
						System.out.println("삭제 성공!");
					}
					break;
				case "L":
					pstmt = con.prepareStatement(sql);
					rs = pstmt.executeQuery();

					while (rs.next()) {
						System.out.printf("%d]%s - %d원[%s]\n", rs.getInt(1), rs.getString(2), rs.getInt(3),
								rs.getString(4));
						System.out.println("----------------------------------------");
					}
					break;
				case "B":
					break kiosk;
				}
				System.out.println("잘 반영 되었죠?");
			}
			System.out.println("찾아주셔서 감사합니다.\n시스템을 종료합니다.");
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			rs.close();
			pstmt.close();
			con.close();
		}

	}
}
