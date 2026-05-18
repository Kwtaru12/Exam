<%-- 学生情報変更JSP --%>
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
   ヘッダー
========================= */
.header{

    height:80px;

    background:#eef5ff;

    border-bottom:1px solid #ddd;

    display:flex;

    justify-content:space-between;

    align-items:center;

    padding:0 40px;

    box-sizing:border-box;
}

.header h1{

    margin:0;

    font-size:28px;
}

.user-area{

    font-size:14px;
}

/* =========================
   全体
========================= */
.container{

    display:flex;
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

.sidebar ul{

    list-style:none;

    padding:0;

    margin:0;
}

.sidebar li{

    margin-bottom:20px;
}

.sidebar a{

    color:#3366ff;

    text-decoration:underline;

    font-size:14px;
}

/* =========================
   メイン
========================= */
.main{

    flex:1;

    padding:20px 30px;
}

/* タイトル */
.page-title{

    background:#eeeeee;

    padding:12px 20px;

    font-size:32px;

    font-weight:bold;

    margin-bottom:20px;
}

/* フォーム */
.student-form{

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

/* select */
.form-group select{

    height:45px;

    border:1px solid #ccc;

    border-radius:5px;

    padding:0 12px;

    font-size:15px;

    background:white;
}

/* checkbox */
.check-area{

    display:flex;

    align-items:center;

    gap:8px;

    margin-bottom:20px;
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
<div class="header">
    <h1>
        得点管理システム
    </h1>
    
    <div class="user-area">
        山田様
        <a href="Logout.action">
            ログアウト
        </a>
    </div>
</div>
<div class="container">
    <div class="sidebar">
        <ul>
            <li>
                <a href="Menu.action">
                    メニュー
                </a>
            </li>

            <li>
                <a href="StudentList.action">
                    学生管理
                </a>
            </li>

            <li>
                成績管理
            </li>

            <li>
                <a href="TestRegist.action">
                    成績登録
                </a>
            </li>

            <li>
                <a href="TestList.action">
                    成績参照
                </a>
            </li>

            <li>
                <a href="SubjectList.action">
                    科目管理
                </a>
            </li>

        </ul>

    </div>

    <div class="main">

        <div class="page-title">

            学生情報変更

        </div>

        <form action="StudentUpdateExecute.action"
              method="get"
              class="student-form">

            <div class="form-group">

                <label>
                    入学年度
                </label>

                <input type="text"
                       name="ent_year"
                       value="${ent_year}"
                       readonly
                       class="readonly-input" />

            </div>

            <div class="form-group">

                <label>
                    学生番号
                </label>

                <input type="text"
                       name="no"
                       value="${no}"
                       readonly
                       class="readonly-input" />

            </div>

            <div class="form-group">

                <label>
                    氏名
                </label>

                <input type="text"
                       name="name"
                       value="${name}"
                       required
                       maxlength="30" />

            </div>

            <div class="form-group">

                <label>
                    クラス
                </label>

                <select name="class_num">

                    <c:forEach var="num"
                               items="${class_num_set}">

                        <option value="${num}"
                            <c:if test="${num==class_num}">
                                selected
                            </c:if>>

                            ${num}

                        </option>

                    </c:forEach>

                </select>

            </div>

            <div class="check-area">

                <label>
                    在学中
                </label>

                <input type="checkbox"
                       name="is_attend"

                    <c:if test="${is_attend}">
                        checked
                    </c:if> />

            </div>

            <div>

                <input type="submit"
                       name="login"
                       value="変更"
                       class="submit-btn" />

            </div>

        </form>

        <a href="StudentList.action"
           class="back-link">

            戻る

        </a>

    </div>

</div>

</body>

</html>