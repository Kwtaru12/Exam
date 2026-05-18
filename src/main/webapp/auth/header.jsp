<%@page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<style>

/* =========================
   ヘッダー
========================= */
.header{

    height:80px;

    background:#eef5ff;

    border-bottom:1px solid #ddd;

    display:flex;

    justify-content:space-between;

    align-items:center;

    padding:0 40px;

    box-sizing:border-box;
}

/* タイトル */
.header-title{

    font-size:28px;

    font-weight:bold;
}

/* 右側 */
.user-area{

    font-size:14px;
}

/* ログアウト */
.user-area a{

    margin-left:10px;

    color:#3366ff;
}

</style>

<div class="header">
    <div class="header-title">
        得点管理システム
    </div>
    <c:if test="${not empty sessionScope.teacher}">
        <div class="user-area">
            ${sessionScope.teacher.name}様
            <a href="Logout.action">
                ログアウト
            </a>
        </div>
    </c:if>
</div>