<%@ page import="com.js.unit.UnitV0" %>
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
</head>
<body class="">
<%
	UnitV0 unit = (UnitV0) request.getAttribute("unit");
%>
<div class="result-box">

<h1>변환결과</h1>

<div class="bg-<%=unit.getColorC()%>">
<%= unit.getNum() %>
	<span class="<%=unit.getColorC()%>"><%=unit%>
	</span>
</div>

<div class="arrow">↓</div>
<div class="value <%=unit.getColorC()%>">
<%= unit.getResult() %>
<span style="color:red;">
	<%= unit.getUnit() %>
	</span>
</div>
<a href="type.html">
<button>돌아가기</button>
</a>
</div>
</body>
</html>