<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Đăng ký</title>

<style>

body{
    font-family:Arial;
    background:#f1f5f9;
}

.container{
    width:400px;
    margin:80px auto;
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
    background:#16a34a;
    color:white;
    border:none;
}

</style>

</head>
<body>

<div class="container">

<h2>Đăng ký tài khoản</h2>

<form action="register" method="post">

    <input type="text"
           name="username"
           placeholder="Tên đăng nhập"
           required>

    <input type="email"
           name="email"
           placeholder="Email"
           required>

    <input type="password"
           name="password"
           placeholder="Mật khẩu"
           required>

    <button type="submit">
        Đăng ký
    </button>

</form>

<br>

<a href="login.jsp">
    Quay lại đăng nhập
</a>

</div>

</body>
</html>