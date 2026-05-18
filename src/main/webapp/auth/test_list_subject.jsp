<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>成績一覧（科目）</title>

<style>

body{
    margin:0;
    font-family:sans-serif;
    background:#f5f5f5;
}

/* メイン */
.main{
    flex:1;
    padding:20px 40px;
    box-sizing:border-box;
}

/* タイトル */
.page-title{
    font-size:32px;
    font-weight:bold;
    margin-bottom:20px;
}

/* 科目情報 */
.subject-info{
    margin-bottom:15px;
    font-size:16px;
}

/* テーブル */
.score-table{
    width:100%;
    border-collapse:collapse;
    background:white;
}

/* セル */
.score-table th,
.score-table td{
    border-bottom:1px solid #dddddd;
    padding:12px;
    text-align:left;
}

/* 見出し */
.score-table th{
    background:#eeeeee;
}

/* エラー */
.error{
    color:red;
    margin-bottom:15px;
}
/* 検索エリア */
.search-area{
    background:white;
    border:1px solid #dddddd;
    padding:20px;
    margin-bottom:20px;
}

/* 横並び */
.form-row{
    display:flex;
    align-items:center;
    margin-bottom:15px;
}

/* 左タイトル */
.left-title{
    width:100px;
    color:#555555;
    font-size:14px;
}

/* 入力エリア */
.search-box{
    display:flex;
    align-items:flex-end;
    gap:15px;
}

/* フォーム */
.form-group{
    display:flex;
    flex-direction:column;
}

/* ラベル */
.form-group label{
    font-size:13px;
    margin-bottom:5px;
}

/* セレクト */
select{
    width:140px;
    height:35px;
    border:1px solid #cccccc;
    border-radius:4px;
    padding-left:5px;
}

/* 科目 */
.subject-select{
    width:190px;
}

/* テキスト */
input[type="text"]{
    width:180px;
    height:35px;
    border:1px solid #cccccc;
    border-radius:4px;
    padding-left:10px;
}

/* ボタン */
.search-btn{
    height:35px;
    padding:0 18px;
    border:none;
    background:#666666;
    color:white;
    border-radius:4px;
    cursor:pointer;
}
/* 全体 */
.container{
    display:flex;
}

/* 線 */
.line{
    border-top:1px solid #dddddd;
    margin:15px 0;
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
        成績一覧（科目）
    </div>
    <!-- 検索エリア -->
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

                        <select name="subject_cd"
                                class="subject-select">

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

        <!-- 線 -->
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

                <div class="search-box">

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

            </div>

        </form>

    </div>
    <!-- エラー -->
    <div class="error">
        ${error}
    </div>

    <!-- 科目情報 -->
    <div class="subject-info">

        科目：
        ${subject_name}

    </div>

<!-- 一覧 -->
<c:if test="${not empty testList}">

<table class="score-table">

    <tr>

        <th>入学年度</th>

        <th>クラス</th>

        <th>学生番号</th>

        <th>氏名</th>

        <th>1回</th>

        <th>2回</th>

    </tr>

    <!-- 同じ学生を重複表示しない -->
    <c:set var="beforeNo" value="" />

    <c:forEach var="t"
               items="${testList}">

        <c:if test="${beforeNo != t.student.no}">

            <tr>

                <!-- 入学年度 -->
                <td>
                    ${t.student.entYear}
                </td>

                <!-- クラス -->
                <td>
                    ${t.classNum}
                </td>

                <!-- 学生番号 -->
                <td>
                    ${t.student.no}
                </td>

                <!-- 氏名 -->
                <td>
                    ${t.student.name}
                </td>

                <!-- 1回 -->
                <td>

                    <c:set var="point1" value="-" />

                    <c:forEach var="x"
                               items="${testList}">

                        <c:if test="${x.student.no == t.student.no && x.no == 1}">

                            <c:set var="point1"
                                   value="${x.point}" />

                        </c:if>

                    </c:forEach>

                    ${point1}

                </td>

                <!-- 2回 -->
                <td>

                    <c:set var="point2" value="-" />

                    <c:forEach var="x"
                               items="${testList}">

                        <c:if test="${x.student.no == t.student.no && x.no == 2}">

                            <c:set var="point2"
                                   value="${x.point}" />

                        </c:if>

                    </c:forEach>

                    ${point2}

                </td>

            </tr>

        </c:if>

        <!-- 学生番号保存 -->
        <c:set var="beforeNo"
               value="${t.student.no}" />

    </c:forEach>

</table>

</c:if>

</div>

</body>
</html>