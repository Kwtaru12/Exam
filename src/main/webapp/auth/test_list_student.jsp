<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>成績一覧（学生）</title>

<style>

body{
    margin:0;
    font-family:sans-serif;
    background:#f5f5f5;
}

/* 全体 */
.container{
    display:flex;
    min-height:calc(100vh - 80px);
}

/* メイン */
.main{
    flex:1;
    padding:20px 30px;
    box-sizing:border-box;
}
/* タイトル */
.page-title{
    font-size:32px;
    font-weight:bold;
    background:#eeeeee;
    padding:12px 20px;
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
    width:120px;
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

/* 線 */
.line{
    border-top:1px solid #dddddd;
    margin:15px 0;
}

/* エラー */
.error{
    color:red;
    margin-bottom:15px;
}

/* 学生情報 */
.student-info{
    margin-bottom:10px;
    font-size:15px;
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
    padding:10px;
    text-align:left;
    font-size:14px;
}

/* 見出し */
.score-table th{
    background:#f3f3f3;
}

</style>

</head>

<body>

<!-- ヘッダー -->
<jsp:include page="header.jsp" />

<div class="container">

    <!-- サイドバー -->
    <jsp:include page="sidebar.jsp" />

    <div class="main">

    <!-- タイトル -->
    <div class="page-title">
        成績参照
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

    <!-- 検索結果 -->
    <c:if test="${not empty testList}">

        <!-- 学生情報 -->
        <div class="student-info">

            氏名：
            ${testList[0].student.name}
            （${testList[0].student.no}）

        </div>

        <!-- 一覧 -->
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

</body>
</html>