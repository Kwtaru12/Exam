<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>
    成績参照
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
   検索エリア
========================= */
.search-area{
    background:white;
    border:1px solid #ddd;
    border-radius:5px;
    padding:20px;
}

/* =========================
   行
========================= */
.form-row{
    display:flex;
    align-items:flex-end;
    gap:15px;
    flex-wrap:wrap;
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
}

/* =========================
   線
========================= */
.line{
    border-top:1px solid #ddd;
    margin:20px 0;
}

/* =========================
   左タイトル
========================= */
.left-title{
    width:90px;
    font-size:14px;
    color:#444;
    padding-bottom:10px;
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
    font-size:13px;
    margin-bottom:6px;
    color:#444;
}

/* select */
.form-group select{
    width:180px;
    height:38px;
    border:1px solid #ccc;
    border-radius:5px;
    padding:0 10px;
    background:white;
}

/* text */
.form-group input[type="text"]{
    width:180px;
    height:38px;
    border:1px solid #ccc;
    border-radius:5px;
    padding:0 10px;
    box-sizing:border-box;
}

/* =========================
   ボタン
========================= */
.search-btn{
    height:38px;
    padding:0 20px;
    background:#666f7a;
    color:white;
    border:none;
    border-radius:5px;
    cursor:pointer;
}

.search-btn:hover{
    opacity:0.8;
}

/* =========================
   説明
========================= */
.info{
    margin-top:15px;
    color:#4fc3ff;
    font-size:13px;
}

/* =========================
   エラー
========================= */
.error{
    color:red;
    margin-top:15px;
}

/* =========================
   テーブル
========================= */
.score-table{
    width:100%;
    border-collapse:collapse;
    margin-top:25px;
    background:white;
}

/* th */
.score-table th{
    background:#eeeeee;
    border:1px solid #ccc;
    padding:10px;
    text-align:center;
}

/* td */
.score-table td{
    border:1px solid #ddd;
    padding:10px;
    text-align:center;
}

</style>

</head>

<body>

<jsp:include page="header.jsp" />

<div class="container">

    <jsp:include page="sidebar.jsp" />

    <div class="main">

        <div class="section-title">
            成績参照
        </div>

        <div class="search-area">

            <!-- 科目検索 -->
            <form action="TestList.action"
                  method="post">

                <div class="form-row">

                    <div class="left-title">
                        科目情報
                    </div>

                    <div class="search-box">

                        <!-- 入学年度 -->
                        <div class="form-group">

                            <label>
                                入学年度
                            </label>

                            <select name="ent_year">

                                <option value="">
                                    --------
                                </option>

                                <c:forEach var="year"
                                           items="${entYearSet}">

                                    <option value="${year}"
                                        <c:if test="${ent_year == year}">
                                            selected
                                        </c:if>>

                                        ${year}

                                    </option>

                                </c:forEach>

                            </select>

                        </div>

                        <!-- クラス -->
                        <div class="form-group">

                            <label>
                                クラス
                            </label>

                            <select name="class_num">

                                <option value="">
                                    --------
                                </option>

                                <c:forEach var="c"
                                           items="${classNumSet}">

                                    <option value="${c}"
                                        <c:if test="${class_num == c}">
                                            selected
                                        </c:if>>
                                        ${c}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        
                        <!-- 科目 -->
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
                        <input type="submit"
                               value="検索"
                               class="search-btn">
                    </div>
                </div>
            </form>
            
            <div class="line"></div>

            <!-- 学生検索 -->
            <form action="TestList.action"
                  method="post">
                <input type="hidden"
                       name="f"
                       value="st">
                <div class="form-row">
                    <div class="left-title">
                        学生情報
                    </div>
                    <div class="form-group">
                        <label>
                            学生番号
                        </label>
                        <input type="text"
                               name="student_no"
                               value="${student_no}"
                               placeholder="学生番号を入力してください">
                    </div>
                    <input type="submit"
                           value="検索"
                           class="search-btn">
                </div>
            </form>

            <div class="info">
                科目情報を選択または学生情報を入力して検索ボタンをクリックしてください
            </div>
            <div class="error">
                ${error}
            </div>
            
            <c:if test="${not empty testList}">
                <table class="score-table">
                    <tr>
                        <th>科目名</th>
                        <th>科目コード</th>
                        <th>回数</th>
                        <th>点数</th>
                    </tr>
                    <c:forEach var="t"
                               items="${testList}">
                        <tr>
                            <td>
                                ${t.subject.name}
                            </td>
                            <td>
                                ${t.subject.cd}
                            </td>
                            <td>
                                ${t.no}
                            </td>
                            <td>
                                ${t.point}
                            </td>
                        </tr>
                    </c:forEach>
                </table>
            </c:if>
        </div>
    </div>
</div>
</body>
</html>