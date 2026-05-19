<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>成績一覧（科目）</title>
<!-- css -->
<style>

body{
    margin:0;
    font-family:sans-serif;
    background:#f5f5f5;
}


.main{
    flex:1;
    padding:20px 40px;
    box-sizing:border-box;
}


.page-title{
    font-size:32px;
    font-weight:bold;
    margin-bottom:20px;
}


.subject-info{
    margin-bottom:15px;
    font-size:16px;
}


.score-table{
    width:100%;
    border-collapse:collapse;
    background:white;
}


.score-table th,
.score-table td{
    border-bottom:1px solid #dddddd;
    padding:12px;
    text-align:left;
}


.score-table th{
    background:#eeeeee;
}

.error{
    color:red;
    margin-bottom:15px;
}

.search-area{
    background:white;
    border:1px solid #dddddd;
    padding:20px;
    margin-bottom:20px;
}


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


.search-box{
    display:flex;
    align-items:flex-end;
    gap:15px;
}


.form-group{
    display:flex;
    flex-direction:column;
}


.form-group label{
    font-size:13px;
    margin-bottom:5px;
}


select{
    width:140px;
    height:35px;
    border:1px solid #cccccc;
    border-radius:4px;
    padding-left:5px;
}

.subject-select{
    width:190px;
}


input[type="text"]{
    width:180px;
    height:35px;
    border:1px solid #cccccc;
    border-radius:4px;
    padding-left:10px;
}

.search-btn{
    height:35px;
    padding:0 18px;
    border:none;
    background:#666666;
    color:white;
    border-radius:4px;
    cursor:pointer;
}

.container{
    display:flex;
}


.line{
    border-top:1px solid #dddddd;
    margin:15px 0;
}
</style>

</head>

<body>


<jsp:include page="header.jsp" />

<div class="container">

    
    <jsp:include page="sidebar.jsp" />

    <div class="main">

    <div class="page-title">
        成績一覧（科目）
    </div>
    
    <div class="search-area">

      
        <form action="TestList.action"
              method="post">

            <div class="form-row">

                <div class="left-title">
                    科目情報
                </div>

                <div class="search-box">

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

      
        <div class="line"></div>

      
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
  
    <div class="error">
        ${error}
    </div>

    <div class="subject-info">

        科目：
        ${subject_name}

    </div>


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

    <c:set var="beforeNo" value="" />

    <c:forEach var="t"
               items="${testList}">

        <c:if test="${beforeNo != t.student.no}">

            <tr>

                <td>
                    ${t.student.entYear}
                </td>

                <td>
                    ${t.classNum}
                </td>

                <td>
                    ${t.student.no}
                </td>

                <td>
                    ${t.student.name}
                </td>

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

        
        <c:set var="beforeNo"
               value="${t.student.no}" />

    </c:forEach>

</table>

</c:if>

</div>

</body>
</html>