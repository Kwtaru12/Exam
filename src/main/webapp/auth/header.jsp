<%@page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<link rel="stylesheet" type="text/css"
      href="<%= request.getContextPath() %>/css/style.css">

<div class="header">
    <h1>得点管理システム</h1>

    <c:if test="${not empty sessionScope.teacher}">
        <div class="user-area">
            ${sessionScope.teacher.name}様
            <a href="Logout.action">ログアウト</a>
        </div>
    </c:if>
</div>