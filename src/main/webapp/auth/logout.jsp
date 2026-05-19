<%@ page contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>
    得点管理システム
</title>

<style>

body{

    margin:0;

    font-family:sans-serif;

    background:#f5f5f5;
}


.logout-container{

    width:800px;

    margin:20px auto;
}


.logout-title{

    background:#eeeeee;

    padding:12px 20px;

    font-size:32px;

    font-weight:bold;

    margin-bottom:10px;
}


.logout-message{

    background:#8fc3ab;

    color:#333;

    text-align:center;

    padding:12px;

    font-size:15px;

    margin-bottom:40px;
}


.login-link{

    color:#3366ff;

    text-decoration:underline;

    font-size:15px;
}


.footer{

    width:800px;

    margin:60px auto 0;

    background:#eeeeee;

    text-align:center;

    padding:10px 0;

    color:#666;

    font-size:14px;
}

</style>

</head>

<body>


<jsp:include page="header.jsp" />

<div class="logout-container">

    <div class="logout-title">

        ログアウト

    </div>

    <div class="logout-message">

        ログアウトしました

    </div>

    <a href="Login.action"
       class="login-link">

        ログイン

    </a>

</div>

<div class="footer">

    © 2023 TIC
    <br>
    大原学園

</div>

</body>

</html>