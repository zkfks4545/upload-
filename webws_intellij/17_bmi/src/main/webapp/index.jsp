<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>BMI 입력</title>
    <link rel="stylesheet" href="bmi.css">
</head>
<body>
<div class="container">

    <form action="hello-servlet" method="post" enctype="multipart/form-data">

        <div class="items">
            <div class="item1">이름</div>
            <div class="item2"><input type="text" name="name" class="text-input"></div>
        </div>

        <div class="items">
            <div class="item1">키(cm)</div>
            <div class="item2"><input type="text" name="H" class="text-input"></div>
        </div>

        <div class="items">
            <div class="item1">체중(kg)</div>
            <div class="item2"><input type="text" name="W" class="text-input"></div>
        </div>

        <div class="items">
            <div class="item1">사진</div>
            <div class="item2">
                <img src="<%=request.getContextPath()%>/img/sample.jpg" class="upload-img" id="preview" onclick="document.getElementById('pic').click()">
                <input type="file" name="pic" id="pic" style="display:none" onchange="previewImage(event)">
            </div>
        </div>

        <div class="items item3">
            <div class="button"><button>계산</button></div>
        </div>

    </form>
</div>

<script>
    function previewImage(event) {
        const reader = new FileReader();
        reader.onload = function(){
            const output = document.getElementById('preview');
            output.src = reader.result;
        };
        reader.readAsDataURL(event.target.files[0]);
    }
</script>

</body>
</html>