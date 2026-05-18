<%-- 学生登録完了JSP --%>
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
    uri="jakarta.tags.core"%>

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
   全体
========================= */
.container{

    display:flex;

    min-height:calc(100vh - 80px);
}

/* =========================
   サイドバー
========================= */
.sidebar{

    width:220px;

    min-height:calc(100vh - 80px);

    padding:30px 20px;

    border-right:1px solid #ddd;

    box-sizing:border-box;

    background:white;
}

/* =========================
   メイン
========================= */
.main{

    flex:1;

    padding:20px 30px;
}

/* =========================
   タイトル
========================= */
.page-title{

    background:#eeeeee;

    padding:12px 20px;

    font-size:32px;

    font-weight:bold;

    margin-bottom:15px;
}

/* =========================
   完了メッセージ
========================= */
.complete-message{

    background:#8fc3ab;

    text-align:center;

    padding:12px;

    font-size:15px;

    margin-bottom:80px;
}

/* =========================
   リンク
========================= */
.link-area{

    margin-top:30px;
}

.link-area a{

    color:#3366ff;

    text-decoration:underline;

    margin-right:50px;

    font-size:15px;
}

/* =========================
   フッター
========================= */
.footer{

    width:800px;

    margin:40px auto 0;

    background:#eeeeee;

    text-align:center;

    padding:10px 0;

    color:#666;

    font-size:14px;
}

</style>

</head>

<body>

<!-- ヘッダー -->
<jsp:include page="header.jsp" />

<!-- 全体 -->
<div class="container">

    <!-- サイドバー -->
    <jsp:include page="sidebar.jsp" />

    <!-- メイン -->
    <div class="main">

        <!-- タイトル -->
        <div class="page-title">

            科目情報登録

        </div>

        <!-- メッセージ -->
        <div class="complete-message">

            登録が完了しました

        </div>

        <!-- リンク -->
        <div class="link-area">

            <a href="SubjectCreate.action">

                戻る

            </a>

            <a href="SubjectList.action">

                科目一覧

            </a>

        </div>

    </div>

</div>

<!-- フッター -->
<div class="footer">

    © 2023 TIC
    <br>
    大原学園

</div>

</body>

</html>