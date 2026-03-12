package com.js.fileupload;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.oreilly.servlet.MultipartRequest;
import com.oreilly.servlet.multipart.DefaultFileRenamePolicy;

@WebServlet("/FileUpload")
public class FileUpload extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
		
		
//		1. 저장경로(로컬, 실제 서버경로)
		String savePath = "C:\\Users\\soldesk\\Desktop\\testdwpt";
		String realsavePath = request.getServletContext().getRealPath("imgFile");
		
		System.out.println(savePath);
		System.out.println(realsavePath);
		
//		서버는 혼자만 사용하는게 아니라 여러 사람이 사용.
//		로컬 파일 이름은 얼마든지 같거나 중복될 수 있음.
//		근데 서버에서 겹치거나 중복이 되면 안되기때문에 파일명 처리가 불가피		.jpg, .txt, .png, ...
		
		
		
//		2. 파일 처리 (객체 생성 만으로도 업로드 기능 처리 끝)
		MultipartRequest mr = new MultipartRequest(request, realsavePath,
					30*1024*1024,		//30mb 파일 최대 허용 용량
					"utf-8",			// req.setChara
					new DefaultFileRenamePolicy()
				);
		
//		1.값 받기(박스 포장을 했으니 그걸 까야 req(비닐)에 접근 가능)
		
		String name = mr.getParameter("name");
		System.out.println(name);
		
//		파일명 읽을때
			// 아까 중복 안되게 처리한 것 때문에 올릴때 파일명이 중요한게 아니고
			// 서버상에 올라간 '그' 이름이 중요함.
		
		String pic = mr.getFilesystemName("pic");
		String etc = mr.getFilesystemName("etc");
		System.out.println(pic+"\n"+etc);
		
		
		response.setCharacterEncoding("utf-8");
        PrintWriter out = response.getWriter();
        out.print("<html>");
        out.print("<head>");
        out.print("<meta charset=\"UTF-8\">");
        out.print("</head>");
        out.print("<body>");

        out.print("<h1>" + name + "</h1>");
        out.printf("<h1><img src='imgFile/%s'></h1>", pic);
        out.printf("<h1>%s</h1>", etc);

        out.printf("<h1><a href='imgFile/%s'>사진보기</a></h1>", pic);
        out.printf("<h1><a href='imgFile/%s'>파일 다운로드</a></h1>", etc);




        out.print("</body>");
        out.print("</html>");
		
	}

}
