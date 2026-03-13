<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>JSP - Hello World</title>
</head>
<body>
    <form action="hello-servlet" method="get">
        <h1>입력화면</h1>
        계산한사람 : <label><input name="name" type="text" /></label>
        같이먹은사람 : <label><input name="count" type="text"></label>
        결제금액 : <label><input name="price" type="text" /></label>
        <button>더치페이!</button>
    </form>
</body>
</html>