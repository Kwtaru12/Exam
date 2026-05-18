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
   フォーム
========================= */
.subject-form{

    width:100%;

    max-width:700px;
}

/* グループ */
.form-group{

    display:flex;

    flex-direction:column;

    margin-bottom:20px;
}

/* ラベル */
.form-group label{

    font-size:15px;

    margin-bottom:8px;
}

/* input */
.form-group input{

    height:45px;

    border:1px solid #ccc;

    border-radius:5px;

    padding:0 12px;

    font-size:15px;

    box-sizing:border-box;
}

/* readonly */
.readonly-input{

    background:#f0f0f0;
}

/* ボタン */
.submit-btn{

    padding:10px 25px;

    background:#2d7df4;

    color:white;

    border:none;

    border-radius:5px;

    font-size:15px;

    cursor:pointer;
}

/* hover */
.submit-btn:hover{

    opacity:0.8;
}

/* 戻る */
.back-link{

    display:inline-block;

    margin-top:20px;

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

            科目情報変更

        </div>

        <!-- フォーム -->
        <form action="SubjectUpdateExecute.action"
              method="post"
              class="subject-form">

            <!-- 科目コード -->
            <div class="form-group">

                <label>
                    科目コード
                </label>

                <input type="text"
                       name="cd"
                       value="${cd}"
                       readonly
                       class="readonly-input" />

            </div>

            <!-- 科目名 -->
            <div class="form-group">

                <label>
                    科目名
                </label>

                <input type="text"
                       name="name"
                       value="${name}"
                       required
                       maxlength="30" />

            </div>

            <!-- 学校コード -->
            <div class="form-group">

                <label>
                    学校コード
                </label>

                <input type="text"
                       name="school_cd"
                       value="${school_cd}"
                       readonly
                       class="readonly-input" />

            </div>

            <!-- ボタン -->
            <div>

                <button type="submit"
                        class="submit-btn">

                    変更

                </button>

            </div>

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