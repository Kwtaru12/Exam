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



.container{
    display:flex;
    min-height:calc(100vh - 80px);
}



.main{
    flex:1;
    padding:20px 30px;
    box-sizing:border-box;
}



.page-title{
    background:#eeeeee;
    padding:12px 20px;
    font-size:22px;
    font-weight:bold;
    margin-bottom:15px;
}



.top-area{
    text-align:right;
    margin-bottom:10px;
}



.create-link{
    color:#3366ff;
    text-decoration:underline;
    font-size:13px;
}



.result-count{
    margin-bottom:8px;
    font-size:13px;
}



.subject-table{
    width:100%;
    border-collapse:collapse;
    background:white;
}


.subject-table th{
    background:#eeeeee;
    padding:10px;
    border-bottom:1px solid #ccc;
    text-align:center;
    font-size:14px;
}



.subject-table td{
    padding:10px;
    border-bottom:1px solid #ddd;
    text-align:center;
    font-size:14px;
}

.subject-table a{
    color:#3366ff;
    text-decoration:underline;
    margin:0 5px;
    font-size:13px;
}



.no-data{
    margin-top:15px;
    font-size:14px;
}

</style>

</head>

<body>


<jsp:include page="header.jsp" />

<div class="container">

    <jsp:include page="sidebar.jsp" />

    <div class="main">

        <div class="page-title">
            科目管理
        </div>

        <div class="top-area">

            <a href="SubjectCreate.action"
               class="create-link">

                新規登録

            </a>

        </div>

        <c:choose>

            <c:when test="${subjects != null && subjects.size() > 0}">

                <div class="result-count">

                    検索結果：
                    ${subjects.size()}件

                </div>

                <table class="subject-table">

                    <tr>

                        <th>
                            科目コード
                        </th>

                        <th>
                            科目名
                        </th>

                        <th>
                        </th>

                    </tr>

                    <c:forEach var="subject"
                               items="${subjects}">

                        <tr>

                            <td>
                                ${subject.cd}
                            </td>

                            <td>
                                ${subject.name}
                            </td>

                            <td>

                                <a href="SubjectUpdate.action?cd=${subject.cd}">
                                    変更
                                </a>

                                <a href="SubjectDelete.action?cd=${subject.cd}">
                                    削除
                                </a>

                            </td>

                        </tr>

                    </c:forEach>

                </table>

            </c:when>

            <c:otherwise>

                <div class="no-data">

                    科目情報が存在しませんでした。

                </div>

            </c:otherwise>

        </c:choose>

    </div>

</div>

</body>

</html>