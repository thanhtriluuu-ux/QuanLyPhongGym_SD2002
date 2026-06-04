<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Đăng nhập</title>

<style>
body{
    font-family:Arial;
    background:#f1f5f9;
}

.container{
    width:400px;
    margin:100px auto;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 10px rgba(0,0,0,.1);
}

input{
    width:100%;
    padding:12px;
    margin:10px 0;
}

button{
    width:100%;
    padding:12px;
    background:#2563eb;
    color:white;
    border:none;
}
</style>

</head>
<body>

<div class="container">

<h2>Đăng nhập</h2>

<form action="login" method="post">

    <input type="text"
           name="username"
           placeholder="Tên đăng nhập">

    <input type="password"
           name="password"
           placeholder="Mật khẩu">

    <button type="submit">
        Đăng nhập
    </button>

</form>

<br>

<a href="Register.jsp">
    Chưa có tài khoản? Đăng ký
</a>

</div>

</body>
</html>