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


.subject-form{

    width:100%;

    max-width:700px;
}


.form-group{

    display:flex;

    flex-direction:column;

    margin-bottom:20px;
}


.form-group label{

    font-size:15px;

    margin-bottom:8px;
}

.form-group input{

    height:45px;

    border:1px solid #ccc;

    border-radius:5px;

    padding:0 12px;

    font-size:15px;

    box-sizing:border-box;
}

.readonly-input{

    background:#f0f0f0;
}

.submit-btn{

    padding:10px 25px;

    background:#2d7df4;

    color:white;

    border:none;

    border-radius:5px;

    font-size:15px;

    cursor:pointer;
}


.submit-btn:hover{

    opacity:0.8;
}


.back-link{

    display:inline-block;

    margin-top:20px;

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

            科目情報変更

        </div>

       
        <form action="SubjectUpdateExecute.action"
              method="post"
              class="subject-form">

            <div class="form-group">

                <label>
                    科目コード
                </label>

                <input type="text"
                       name="cd"
                       value="${cd}"
                       readonly
                       class="readonly-input" />

            </div>

            <div class="form-group">

                <label>
                    科目名
                </label>

                <input type="text"
                       name="name"
                       value="${name}"
                       required
                       maxlength="30" />

            </div>

            <div class="form-group">

                <label>
                    学校コード
                </label>

                <input type="text"
                       name="school_cd"
                       value="${school_cd}"
                       readonly
                       class="readonly-input" />

            </div>

            <div>

                <button type="submit"
                        class="submit-btn">

                    変更

                </button>

            </div>

        </form>

        <a href="SubjectList.action"
           class="back-link">

            戻る

        </a>

    </div>

</div>

</body>

</html>