<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.oreilly.servlet.MultipartRequest" %>
<%@ page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy" %>
<!doctype html>
<html>
  <head>
    <meta charset="UTF-8" />
    <title>Insert title here</title>
    <link rel="stylesheet" href="bmi.css" />
  </head>
  <body>
  <%
  	request.setCharacterEncoding("UTF-8");
  String realsavePath = request.getServletContext().getRealPath("img");
  MultipartRequest mr = new MultipartRequest(request, realsavePath,
			100*1024*1024,		//100mb 파일 최대 허용 용량
			"utf-8",			// req.setChara
			new DefaultFileRenamePolicy()
		);
  
  	String name = mr.getParameter("name");
  	double height = Double.parseDouble(mr.getParameter("height"));
  	double weight = Double.parseDouble(mr.getParameter("weight"));
  	double m = height/100;
  	double bmiCal = weight/(m*m);
  	String bmiUnit = (bmiCal < 18.5 ? "저체중" : bmiCal < 23 ? "정상" 
  			: bmiCal < 25 ? "과체중" : bmiCal < 30 ? "경도비만" 
  			: bmiCal < 35 ? "중증도비만" : "고도비만");
    String bmi = String.format("%.1f", bmiCal);
    
    String pic = mr.getFilesystemName("pic");
  %>
  
  
    <form action="BMI.html" method="post">
      <div class="container">
      <div class="title">BMI 계산기</div>
        <div class="items">
          <div class="item1">이름</div>
          <div class="item2">
            <%=name %>
          </div>
        </div>
        <div class="items">
          <div class="item1">키(cm)</div>
          <div class="item2">
            <%=height%>
          </div>
        </div>
        <div class="items">
          <div class="item1">체중(KG)</div>
          <div class="item2">
            <%=weight%>
          </div>
        </div>
        <div class="items">
          <div class="item1">BMI</div>
          <div class="item2">
            <%=bmi%>
          </div>
        </div>
        <div class="items">
          <div class="item1">결과</div>
          <div class="item2">
            <%=bmiUnit%>
          </div>
        </div>
        <div class="items">
  <div class="item1">사진</div>
  <div class="item2">
    <% if(pic != null){ %>
      <img src="img/<%=pic%>" class="upload-img">
    <% }else{ %>
    	<img
        src="img/sample2.jpg"
        class="upload-img">
    <%	}%>
  </div>
</div>
        <div class="items item3">
          <div class="button"><button>다시하기</button></div>
        </div>
      </div>
    </form>
  </body>
</html>
