<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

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

/* =========================
   ヘッダー
========================= */

.header{
    height:90px;
    background:#eef3fb;
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:0 40px;
    box-sizing:border-box;
    border-bottom:1px solid #dddddd;
}

.system-title{
    font-size:32px;
    font-weight:bold;
}

.user-area{
    font-size:14px;
}

.logout-link{
    color:#3366ff;
    margin-left:10px;
}

/* =========================
   全体
========================= */

.container{
    display:flex;
    min-height:calc(100vh - 150px);
}

/* =========================
   サイドバー
========================= */

.sidebar{
    width:250px;
    background:white;
    border-right:1px solid #dddddd;
    padding:30px 20px;
    box-sizing:border-box;
}

.sidebar-title{
    color:#3366ff;
    text-decoration:underline;
    margin-bottom:20px;
    display:block;
}

.menu-group{
    margin-bottom:30px;
}

.menu-title{
    margin-bottom:10px;
    font-weight:bold;
}

.sidebar a{
    color:#3366ff;
    display:block;
    margin:10px 0;
}

/* =========================
   メイン
========================= */

.main{
    flex:1;
    padding:20px;
    box-sizing:border-box;
}

/* タイトル */

.page-title{
    background:#eeeeee;
    padding:12px 20px;
    font-size:32px;
    font-weight:bold;
    margin-bottom:40px;
}

/* =========================
   カードエリア
========================= */

.card-area{
    display:flex;
    gap:25px;
}

/* カード */

.card{
    width:260px;
    height:170px;
    border-radius:5px;
    display:flex;
    justify-content:center;
    align-items:center;
    flex-direction:column;
    box-shadow:0 3px 8px rgba(0,0,0,0.15);
}

/* 色 */

.student-card{
    background:#e7c5c5;
}

.score-card{
    background:#c7e4c7;
}

.subject-card{
    background:#ccc9ea;
}

/* リンク */

.card a{
    color:#3366ff;
    font-size:22px;
    margin:8px 0;
}

/* 成績管理タイトル */

.card-title{
    font-size:26px;
    margin-bottom:10px;
}

/* =========================
   フッター
========================= */

.footer{
    height:80px;
    background:#eeeeee;
    display:flex;
    justify-content:center;
    align-items:center;
    flex-direction:column;
    font-size:14px;
    color:#666666;
    border-top:1px solid #dddddd;
}

</style>

</head>

<body>

<!-- ヘッダー -->
<div class="header">

    <div class="system-title">
        得点管理システム
    </div>

    <div class="user-area">
    ${sessionScope.teacher.name}様
        <a href="Logout.action"
           class="logout-link">

            ログアウト

        </a>

    </div>

</div>

<!-- 全体 -->
<div class="container">

    <!-- サイドバー -->
    <div class="sidebar">

        <a href="#"
           class="sidebar-title">

            メニュー

        </a>

        <div class="menu-group">

            <a href="StudentList.action">
                学生管理
            </a>

        </div>

        <div class="menu-group">

            <div class="menu-title">
                成績管理
            </div>

            <a href="TestRegist.action">
                成績登録
            </a>

            <a href="TestList.action">
                成績参照
            </a>

        </div>

        <div class="menu-group">

            <a href="SubjectList.action">
                科目管理
            </a>

        </div>

    </div>

    <!-- メイン -->
    <div class="main">

        <div class="page-title">
            メニュー
        </div>

        <!-- カード -->
        <div class="card-area">

            <!-- 学生管理 -->
            <div class="card student-card">

                <a href="StudentList.action">
                    学生管理
                </a>

            </div>

            <!-- 成績管理 -->
            <div class="card score-card">

                <div class="card-title">
                    成績管理
                </div>

                <a href="TestRegist.action">
                    成績登録
                </a>

                <a href="TestList.action">
                    成績参照
                </a>

            </div>

            <!-- 科目管理 -->
            <div class="card subject-card">

                <a href="SubjectList.action">
                    科目管理
                </a>

            </div>

        </div>

    </div>

</div>

<!-- フッター -->
<div class="footer">

    <div>
        © 2023 TIC
    </div>

    <div>
        大原学園
    </div>

</div>

</body>

</html>