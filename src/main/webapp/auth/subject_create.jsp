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
    margin-bottom:20px;
}



.subject-form{
    width:100%;
}


.form-group{
    display:flex;
    flex-direction:column;
    margin-bottom:20px;
}



.form-group label{
    font-size:14px;
    margin-bottom:8px;
}



.form-group input{
    height:40px;
    border:1px solid #ccc;
    border-radius:5px;
    padding:0 12px;
    font-size:14px;
    box-sizing:border-box;
}

.submit-btn{
    padding:10px 20px;
    background:#0066ff;
    color:white;
    border:none;
    border-radius:5px;
    font-size:14px;
    cursor:pointer;
}


.submit-btn:hover{
    opacity:0.8;
}



.error{
    color:red;
    font-size:13px;
    margin-top:5px;
}


.back-link{
    display:inline-block;
    margin-top:15px;
    color:#3366ff;
    text-decoration:underline;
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
            科目情報登録
        </div>

       
        <form action="SubjectCreateExecute.action"
              method="post"
              class="subject-form">

           
            <div class="form-group">

                <label>
                    科目コード
                </label>

                <input type="text"
                       name="cd"
                       value="${param.cd}"
                       placeholder="科目コードを入力してください">

                <div class="error">
                    ${errors.cd}
                </div>

            </div>

            <div class="form-group">

                <label>
                    科目名
                </label>

                <input type="text"
                       name="name"
                       value="${param.name}"
                       placeholder="科目名を入力してください">

                <div class="error">
                    ${errors.name}
                </div>

            </div>

            
            <button type="submit"
                    class="submit-btn">

                登録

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