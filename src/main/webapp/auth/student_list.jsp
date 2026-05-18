<%-- 学生一覧JSP --%>
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<style>
body{
    margin:0;
    font-family:sans-serif;
    background:#f5f5f5;
}
/* =========================
   全体レイアウト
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
   学生管理画面
========================= */
/* タイトル */
.page-title{

    background:#eeeeee;

    padding:12px 20px;

    font-size:32px;

    font-weight:bold;

    margin-bottom:20px;
}
/* 検索ボックス */
.search-box{

    border:1px solid #ddd;

    background:#fafafa;

    padding:20px;

    margin-bottom:15px;
}
/* 上部 */
.search-top{

    text-align:right;

    margin-bottom:15px;
}
/* 新規登録 */
.create-link{

    color:#0066ff;

    text-decoration:underline;

    font-size:14px;
}

/* フォーム */
.search-form{

    display:flex;

    align-items:flex-end;

    gap:20px;

    flex-wrap:wrap;
}

/* グループ */
.form-group{

    display:flex;

    flex-direction:column;
}

/* ラベル */
.form-group label{

    font-size:14px;

    margin-bottom:5px;
}

/* select */
.form-group select{

    width:220px;

    height:40px;

    border:1px solid #ccc;

    border-radius:5px;

    padding:5px;
}

/* checkbox */
.check-group{

    display:flex;

    align-items:center;

    gap:5px;

    margin-bottom:10px;
}

/* ボタン */
.search-btn{

    width:80px;

    height:40px;

    background:#666;

    color:white;

    border:none;

    border-radius:5px;

    cursor:pointer;
}

/* 件数 */
.result-count{

    margin-bottom:10px;

    font-size:14px;
}

/* テーブル */
.student-table{

    width:100%;

    border-collapse:collapse;

    background:white;
}

/* ヘッダー */
.student-table th{

    background:#eeeeee;

    padding:12px;

    border-bottom:1px solid #ccc;

    text-align:center;
}

/* td */
.student-table td{

    padding:12px;

    border-bottom:1px solid #ddd;

    text-align:center;
}

/* リンク */
.student-table a{

    color:#0066ff;

    text-decoration:underline;
}

/* データなし */
.no-data{

    margin-top:10px;

    font-size:14px;
}

</style>
<meta charset="UTF-8">

<title>
    得点管理システム
</title>

</head>
<body>
    <jsp:include page="header.jsp" />
    <div class="container">
        <jsp:include page="sidebar.jsp" />
        <div class="main">
            <div class="page-title">
                学生管理
            </div>
        <div class="search-box">
                <div class="search-top">
                    <a href="StudentCreate.action"
                       class="create-link">新規登録
                    </a>
                </div>
                <form method="get"
                      class="search-form">
                   <div class="form-group">
                        <label>
                            入学年度
                        </label>
                        <select name="f1">
                            <option value="0">
                                --------
                            </option>
                            <option value="2020">
                                2020
                            </option>
                            <option value="2021">
                                2021
                            </option>
                            <option value="2022">
                                2022
                            </option>
                            <option value="2023">
                                2023
                            </option>
                            <option value="2024">
                                2024
                            </option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>
                            クラス
                        </label>
                        <select name="f2">
                            <option value="0">
                                --------
                            </option>
                            <c:forEach var="num"
                                       items="${classnum}">
                                <option value="${num}">
                                    ${num}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="check-group">
                        <input type="checkbox"
                               name="f3"/>
                        <label>
                            在学中
                        </label>
                    </div>
                    <button class="search-btn">
                        絞込み
                    </button>
                </form>
                <div class="error">
                    ${errors.get("f1")}
                </div>
            </div>
            <c:choose>
                <c:when test="${student.size()>0}">
                    <div class="result-count">
                        検索結果：
                        ${student.size()}件
                    </div>
                    <table class="student-table">
                        <tr>
                            <th>
                                入学年度
                            </th>
                            <th>
                                学生番号
                            </th>
                            <th>
                                氏名
                            </th>
                            <th>
                                クラス
                            </th>
                            <th>
                                在学中
                            </th>

                            <th>
                            </th>

                        </tr>
                        <c:forEach var="student"
                                   items="${student}">
                            <tr>
                                <td>
                                    ${student.entYear}
                                </td>
                                <td>
                                    ${student.no}
                                </td>
                                <td>
                                    ${student.name}
                                </td>
                                <td>
                                    ${student.classNum}
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${student.isAttend}">
                                            ◯
                                        </c:when>
                                        <c:otherwise>
                                            ×
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <a href="StudentUpdate.action?no=${student.no}">
                                        変更
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </table>
                </c:when>
                <c:otherwise>
                    <div>
                        学生情報が存在しませんでした。
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>