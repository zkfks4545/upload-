<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

<style>
body{
    font-family: Arial, sans-serif;
    background:#f2f4f7;
    display:flex;
    justify-content:center;
    align-items:center;
    flex-direction:column;
    height:100vh;
    margin:0;
    transition: background 0.3s;
}
.result-box{
    background:white;
    padding:40px 30px;
    border-radius:12px;
    box-shadow:0 6px 20px rgba(0,0,0,0.15);
    text-align:center;
    width:320px;
    margin-bottom:20px;
}

.value{
    padding:14px;
    border-radius:8px;
    font-weight:bold;
    margin:12px 0;
    font-size:16px;
    transition: all 0.3s ease;
}

/* 단위별 색상 */
.length{ background:#e8f1ff; color:#2c5cc5; }
.space{ background:#fff4e5; color:#c76b00; }
.temp{ background:#ffe8e8; color:#c5221f; }
.fast{ background:#e8f7ee; color:#1e8e3e; }
.black{ background:#f8f8f8; color:#333; font-style:italic; }

.arrow{
    font-size:28px;
    margin:12px 0;
    color:#666;
}

/* 돌아가기 버튼 */
a{
    text-decoration:none;
    width:320px;
}

a button{
    width:100%;
    padding:12px;
    border:none;
    background:#4a90e2;
    color:white;
    font-size:16px;
    border-radius:6px;
    cursor:pointer;
    transition: all 0.2s ease;
}

a button:hover{
    background:#357abd;
    transform: translateY(-2px);
}
</style>
<%
String xx = request.getParameter("cal");
String calc = request.getParameter("addr");
String result ="", insert = "";//계산하는 값, 입력받은값
String st = "", end = "";	//단위 unit
String color = "";	//색상클래스
double rs;
%>
</head>
<%
	if(xx != null){
	
	boolean valid = false;

    if(calc.equals("temp") && xx.matches("-?\\d+(\\.\\d+)?"))
        valid = true;   // 온도는 음수 허용
    else if(!calc.equals("temp") && xx.matches("\\d+(\\.\\d+)?"))
        valid = true;   // 다른 단위는 양수만

    if(valid){
        double x = Double.parseDouble(xx);
        insert = String.format("%.1f ", x);
	
	switch(calc){
	case "length":
		rs = x/2.54;
		result = String.format("%.1f ", rs);
		st = "cm";
		end = "inch";
		color = "length";
		break;
	case "space":
		rs = x/3.306;
		result = String.format("%.1f ", rs);
		st = "㎡";
		end = "평";
		color = "space";
		break;
	case "temp":
		rs = (x*1.8)+32;
		result = String.format("%.1f ", rs);
		st = "°C";
		end = "°F";
		color = "temp";
		break;
	case "fast":
		rs = x/1.609;
		result = String.format("%.1f ", rs);
		st = "km/h";
		end = "mi/h";
		color = "fast";
		break;
	}
%>
<body class="<%=color%>">
<div class="result-box">

<h1>변환결과</h1>

<div class="value <%=color%>">
<%= insert %>
	<span style="color:red;">
	<%= st %>
	</span>
</div>

<div class="arrow">↓</div>
<%}else{
	result = "유효한 값이 아닙니다.";
	}
}%>
<div class="value <%=color%>">
<%= result %>
<span style="color:red;">
	<%= end %>
	</span>
</div>
<a href="type.html">
<button>돌아가기</button>
</a>
</div>
</body>
</html>