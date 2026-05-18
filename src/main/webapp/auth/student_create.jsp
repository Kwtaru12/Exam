<%-- 学生登録JSP --%>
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

    padding:30px;

    box-sizing:border-box;
}

/* タイトル */
.page-title{

    background:#eeeeee;

    padding:15px 20px;

    font-size:32px;

    font-weight:bold;

    margin-bottom:30px;
}

/* フォーム */
.student-form{

    width:100%;
}

/* グループ */
.form-group{

    display:flex;

    flex-direction:column;

    margin-bottom:20px;
}

/* ラベル */
.form-group label{

    font-size:16px;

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

/* select */
.form-group select{

    height:45px;

    border:1px solid #ccc;

    border-radius:5px;

    padding:0 12px;

    font-size:15px;

    background:white;
}

/* ボタン */
.submit-btn{

    padding:10px 20px;

    background:#666;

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

/* エラー */
.error{

    color:red;

    font-size:14px;

    margin-top:5px;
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
<jsp:include page="header.jsp" />
<div class="container">
    <jsp:include page="sidebar.jsp" />
    <div class="main">
        <div class="page-title">
            学生情報登録
        </div>
        <form action="StudentCreateExecute.action"
              method="get"
              class="student-form">
            <div class="form-group">
                <label>入学年度</label>
                <select name="ent_year">
                    <option value="0">
                        --------
                    </option>
                    <option value="2024">2024</option>
                    <option value="2025">2025</option>
                    <option value="2026">2026</option>
                    <option value="2027">2027</option>
                    <option value="2028">2028</option>
                </select>

                <div class="error">
                    ${errors.get("1")}
                </div>
            </div>
            <div class="form-group">
                <label>学生番号</label>
                <input type="text"
                       name="no"
                       value="${no}"
                       required
                       maxlength="10"
                       placeholder="学生番号を入力してください" />
                <div class="error">
                    ${errors.get("2")}
                </div>
            </div>
            <div class="form-group">
                <label>氏名</label>
                <input type="text"
                       name="name"
                       value="${name}"
                       required
                       maxlength="30"
                       placeholder="氏名を入力してください" />
            </div>
            <div class="form-group">
                <label>クラス</label>
                <select name="class_num">
                    <c:forEach var="num"
                               items="${classnum}">
                        <option value="${num}">
                            ${num}
                        </option>
                    </c:forEach>
                </select>
            </div>
            <div>
                <button name="end"
                        class="submit-btn">
                    登録して終了
                </button>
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