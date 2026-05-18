<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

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
   メイン
========================= */
.main{

    flex:1;

    padding:30px;

    box-sizing:border-box;
}

/* =========================
   タイトル
========================= */
.page-title{

    background:#eeeeee;

    padding:15px 20px;

    font-size:32px;

    font-weight:bold;

    margin-bottom:30px;
}

/* =========================
   メッセージ
========================= */
.delete-message{

    font-size:18px;

    margin-bottom:30px;
}

/* =========================
   削除ボタン
========================= */
.delete-btn{

    padding:10px 25px;

    background:#e74c3c;

    color:white;

    border:none;

    border-radius:5px;

    font-size:15px;

    cursor:pointer;
}

/* hover */
.delete-btn:hover{

    opacity:0.8;
}

/* =========================
   戻る
========================= */
.back-link{

    display:inline-block;

    margin-top:40px;

    color:#3366ff;

    font-size:15px;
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

            科目情報削除

        </div>

        <!-- メッセージ -->
        <div class="delete-message">

            「${subject.name}(${subject.cd})」を削除してもよろしいですか？

        </div>

        <!-- 削除フォーム -->
        <form action="SubjectDeleteExecute.action"
              method="post">

            <input type="hidden"
                   name="cd"
                   value="${subject.cd}" />

            <button type="submit"
                    class="delete-btn">

                削除

            </button>

        </form>

        <!-- 戻る -->
        <a href="SubjectList.action"
           class="back-link">

            戻る

        </a>

    </div>

</div>

</body>

</html>