<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>得点管理システム</title>

<style>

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
    padding:20px 30px;
    box-sizing:border-box;
}

/* =========================
   タイトル
========================= */

.page-title{
    background:#eeeeee;
    padding:12px 20px;
    font-size:22px;
    font-weight:bold;
    margin-bottom:20px;
}

/* =========================
   フォーム
========================= */

.subject-form{
    width:100%;
}

/* =========================
   入力グループ
========================= */

.form-group{
    display:flex;
    flex-direction:column;
    margin-bottom:20px;
}

/* ラベル */

.form-group label{
    font-size:14px;
    margin-bottom:8px;
}

/* input */

.form-group input{
    height:40px;
    border:1px solid #ccc;
    border-radius:5px;
    padding:0 12px;
    font-size:14px;
    box-sizing:border-box;
}

/* ボタン */

.submit-btn{
    padding:10px 20px;
    background:#0066ff;
    color:white;
    border:none;
    border-radius:5px;
    font-size:14px;
    cursor:pointer;
}

/* hover */

.submit-btn:hover{
    opacity:0.8;
}

/* エラー */

.error{
    color:red;
    font-size:13px;
    margin-top:5px;
}

/* 戻る */

.back-link{
    display:inline-block;
    margin-top:15px;
    color:#3366ff;
    text-decoration:underline;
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

        <!-- フォーム -->
        <form action="SubjectCreateExecute.action"
              method="post"
              class="subject-form">

            <!-- 科目コード -->
            <div class="form-group">

                <label>
                    科目コード
                </label>

                <input type="text"
                       name="cd"
                       value="${param.cd}"
                       placeholder="科目コードを入力してください">

                <div class="error">
                    ${errors.cd}
                </div>

            </div>

            <!-- 科目名 -->
            <div class="form-group">

                <label>
                    科目名
                </label>

                <input type="text"
                       name="name"
                       value="${param.name}"
                       placeholder="科目名を入力してください">

                <div class="error">
                    ${errors.name}
                </div>

            </div>

            <!-- ボタン -->
            <button type="submit"
                    class="submit-btn">

                登録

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