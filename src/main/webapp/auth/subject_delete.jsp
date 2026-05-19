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

    padding:30px;

    box-sizing:border-box;
}


.page-title{

    background:#eeeeee;

    padding:15px 20px;

    font-size:32px;

    font-weight:bold;

    margin-bottom:30px;
}


.delete-message{

    font-size:18px;

    margin-bottom:30px;
}


.delete-btn{

    padding:10px 25px;

    background:#e74c3c;

    color:white;

    border:none;

    border-radius:5px;

    font-size:15px;

    cursor:pointer;
}


.delete-btn:hover{

    opacity:0.8;
}


.back-link{

    display:inline-block;

    margin-top:40px;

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

            科目情報削除

        </div>

        <div class="delete-message">

            「${subject.name}(${subject.cd})」を削除してもよろしいですか？

        </div>

        <form action="SubjectDeleteExecute.action"
              method="post">

            <input type="hidden"
                   name="cd"
                   value="${subject.cd}" />

            <button type="submit"
                    class="delete-btn">

                削除

            </button>

        </form>

        <a href="SubjectList.action"
           class="back-link">

            戻る

        </a>

    </div>

</div>

</body>

</html>