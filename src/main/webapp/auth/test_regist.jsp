<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>
    成績管理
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
.section-title{

    background:#eeeeee;

    padding:15px 20px;

    font-size:32px;

    font-weight:bold;

    margin-bottom:20px;
}

/* =========================
   検索ボックス
========================= */
.search-box{

    display:flex;

    align-items:flex-end;

    gap:15px;

    flex-wrap:wrap;

    border:1px solid #ddd;

    background:white;

    padding:20px;

    border-radius:5px;

    margin-bottom:20px;
}

/* =========================
   フォームグループ
========================= */
.form-group{

    display:flex;

    flex-direction:column;
}

/* ラベル */
.form-group label{

    font-size:14px;

    margin-bottom:8px;
}

/* select */
.form-group select{

    width:190px;

    height:40px;

    border:1px solid #ccc;

    border-radius:5px;

    padding:0 10px;

    font-size:14px;
}

/* =========================
   検索ボタン
========================= */
.search-btn{

    height:40px;

    padding:0 20px;

    background:#666;

    color:white;

    border:none;

    border-radius:5px;

    cursor:pointer;
}

/* hover */
.search-btn:hover{

    opacity:0.8;
}

/* =========================
   エラー
========================= */
.error{

    color:red;

    margin-bottom:20px;

    font-size:14px;
}

/* =========================
   テーブル
========================= */
.score-table{

    width:100%;

    border-collapse:collapse;

    background:white;

    margin-bottom:20px;
}

/* th */
.score-table th{

    background:#eeeeee;

    padding:12px;

    border-bottom:1px solid #ccc;

    text-align:center;
}

/* td */
.score-table td{

    padding:12px;

    border-bottom:1px solid #ddd;

    text-align:center;
}

/* 点数input */
.score-input{

    width:80px;

    height:35px;

    border:1px solid #ccc;

    border-radius:5px;

    text-align:center;
}

/* =========================
   登録ボタン
========================= */
.register-btn{

    padding:10px 25px;

    background:#2d7df4;

    color:white;

    border:none;

    border-radius:5px;

    font-size:15px;

    cursor:pointer;
}

/* hover */
.register-btn:hover{

    opacity:0.8;
}

</style>

</head>

<body>


<jsp:include page="header.jsp" />

<div class="container">

    <jsp:include page="sidebar.jsp" />

    <div class="main">

        <div class="section-title">

            成績管理

        </div>

        <form action="TestRegist.action"
              method="post">

            <div class="search-box">

                <div class="form-group">

                    <label>
                        入学年度
                    </label>

                    <select name="ent_year">

                        <option value="">
                            --------
                        </option>

                        <option value="2022"
                            <c:if test="${ent_year == 2022}">
                                selected
                            </c:if>>
                            2022
                        </option>

                        <option value="2023"
                            <c:if test="${ent_year == 2023}">
                                selected
                            </c:if>>
                            2023
                        </option>

                        <option value="2024"
                            <c:if test="${ent_year == 2024}">
                                selected
                            </c:if>>
                            2024
                        </option>

                    </select>

                </div>

                
                <div class="form-group">

                    <label>
                        クラス
                    </label>

                    <select name="class_num">

                        <option value="">
                            --------
                        </option>

                        <option value="101"
                            <c:if test="${class_num == '101'}">
                                selected
                            </c:if>>
                            101
                        </option>

                        <option value="102"
                            <c:if test="${class_num == '102'}">
                                selected
                            </c:if>>
                            102
                        </option>

                        <option value="201"
                            <c:if test="${class_num == '201'}">
                                selected
                            </c:if>>
                            201
                        </option>

                        <option value="211"
                            <c:if test="${class_num == '211'}">
                                selected
                            </c:if>>
                            211
                        </option>

                    </select>

                </div>

                
                <div class="form-group">

                    <label>
                        科目
                    </label>

                    <select name="subject_cd">

                        <option value="">
                            --------
                        </option>

                        <c:forEach var="s"
                                   items="${subjectList}">

                            <option value="${s.cd}"

                                <c:if test="${subject_cd == s.cd}">
                                    selected
                                </c:if>>

                                ${s.name}

                            </option>

                        </c:forEach>

                    </select>

                </div>
                <div class="form-group">
                    <label>
                        回数
                    </label>
                    <select name="no">
                        <option value="">
                            ----
                        </option>
                        <option value="1"
                            <c:if test="${no == 1}">
                                selected
                            </c:if>>
                            1
                        </option>
                        <option value="2"
                            <c:if test="${no == 2}">
                                selected
                            </c:if>>
                            2
                        </option>
                    </select>
                </div>
                <input type="submit"
                       value="検索"
                       class="search-btn">
            </div>
            <div class="error">
                ${error}
            </div>
            <c:if test="${searched}">
            <div class="score-area">

                <input type="hidden"
                       name="ent_year"
                       value="${ent_year}">

                <input type="hidden"
                       name="class_num"
                       value="${class_num}">

                <input type="hidden"
                       name="subject_cd"
                       value="${subject_cd}">

                <input type="hidden"
                       name="no"
                       value="${no}">

                <table class="score-table">
                    <tr>
                        <th>
                            学生番号
                        </th>
                        <th>
                            氏名
                        </th>
                        <th>
                            点数
                        </th>
                    </tr>
                    <c:forEach var="t"
                               items="${testList}">
                    <tr>
                        <td>
                            ${t.student.no}
                            <input type="hidden"
                                   name="student_no"
                                   value="${t.student.no}">
                        </td>
                        <td>
                            ${t.student.name}
                        </td>
                        <td>
                            <input type="text"
                                   name="point"
                                   value="${t.point == 0 ? '' : t.point}"
                                   class="score-input">
                        </td>
                    </tr>
                    </c:forEach>
                </table>
                <input type="submit"
                       formaction="TestRegistExecute.action"
                       value="登録して終了"
                       class="register-btn">
            </div>
            </c:if>
        </form>
    </div>
</div>
</body>
</html>