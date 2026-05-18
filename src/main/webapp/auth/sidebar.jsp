<%@page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<style>

/* =========================
   サイドバー
========================= */
.sidebar{

    width:220px;

    padding:25px 20px;

    border-right:1px solid #ddd;

    box-sizing:border-box;
}

/* リスト */
.sidebar ul{

    list-style:none;

    padding:0;

    margin:0;
}

/* 項目 */
.sidebar li{

    margin-bottom:18px;
}

/* リンク */
.sidebar a{

    color:#3366ff;

    text-decoration:underline;

    font-size:15px;
}

/* hover */
.sidebar a:hover{

    opacity:0.7;
}

</style>
<c:if test="${not empty sessionScope.teacher}">

    <div class="sidebar">

        <ul>

            <li>
                <a href="Menu.action">メニュー</a>
            </li>

            <li>
                <a href="StudentList.action">学生管理</a>
            </li>

            <li>
                成績管理
            </li>

            <li>
                <a href="TestRegist.action">成績登録</a>
            </li>

            <li>
                <a href="TestList.action">成績参照</a>
            </li>

            <li>
                <a href="SubjectList.action">科目管理</a>
            </li>

        </ul>

    </div>

</c:if>