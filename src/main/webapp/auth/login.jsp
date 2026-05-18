<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>
    得点管理システム
</title>
<style>
/* =========================
   body
========================= */
body{

    margin:0;

    font-family:sans-serif;

    background:#f5f5f5;
}

/* =========================
   ログイン全体
========================= */
.login-container{

    width:100%;

    display:flex;

    justify-content:center;

    margin-top:60px;
}

/* =========================
   ログインボックス
========================= */
.login-box{

    width:400px;

    background:white;

    border:1px solid #ddd;
}

/* =========================
   タイトル
========================= */
.login-title{

    background:#eeeeee;

    text-align:center;

    font-size:32px;

    font-weight:bold;

    padding:12px 0;
}

/* =========================
   中身
========================= */
.login-body{

    padding:30px;
}

/* =========================
   input
========================= */
.login-body input[type="text"],
.login-body input[type="password"]{

    width:100%;

    height:45px;

    border:1px solid #ccc;

    border-radius:5px;

    padding:0 12px;

    box-sizing:border-box;

    font-size:15px;
}

/* =========================
   パスワード表示
========================= */
.login-option{

    margin-top:15px;

    text-align:center;

    font-size:14px;
}

/* =========================
   ボタン
========================= */
.login-btn{

    width:120px;

    height:42px;

    background:#0066ff;

    color:white;

    border:none;

    border-radius:5px;

    font-size:15px;

    cursor:pointer;

    display:block;

    margin:0 auto;
}

/* hover */
.login-btn:hover{

    opacity:0.8;
}

/* =========================
   エラー
========================= */
.error{

    color:red;

    text-align:center;

    margin-top:15px;
}

/* =========================
   フッター
========================= */
.footer{

    margin:60px auto 0;

    width:800px;

    background:#eeeeee;

    text-align:center;

    padding:10px 0;

    font-size:14px;

    color:#666;
}

</style>
</head>
<body>
<jsp:include page="header.jsp" />
<div class="login-container">
    <div class="login-box">
        <div class="login-title">
            ログイン
        </div>
        <div class="login-body">
            <form action="LoginExecute.action"
                  method="post">
                <div>
                    <input
                        type="text"
                        id="id"
                        name="id"
                        maxlength="10"
                        placeholder="ID"
                        required
                        style="ime-mode: inactive;"
                    >
                </div>
                <br>
                <div>
                    <input
                        type="password"
                        id="password"
                        name="password"
                        maxlength="30"
                        placeholder="パスワード"
                        required
                        style="ime-mode: inactive;"
                    >
                </div>
                <div class="login-option">
                    <input type="checkbox"
                           id="chk_d_ps">
                    <label for="chk_d_ps">
                        パスワードを表示
                    </label>
                </div>
                <br>
                <button type="submit"
                        class="login-btn">
                    ログイン
                </button>
            </form>
            <c:if test="${not empty message}">
                <p class="error">
                    ${message}
                </p>
            </c:if>
        </div>
    </div>
</div>
<div class="footer">
    © 2023 TIC
    <br>
    大原学園
</div>
<script>

const chk =
    document.getElementById("chk_d_ps");

const pw =
    document.getElementById("password");

chk.addEventListener("change", function(){

    if(chk.checked){

        pw.type = "text";

    }else{

        pw.type = "password";

    }

});

</script>
</body>
</html>