<%@page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<jsp:include page="header.jsp" />

<div class="sidebar">

  <c:if test="${not empty sessionScope.teacher}">

    <nav>
      <ul>

        <li><a href="Menu.action">メニュー</a></li>

        <li><a href="StudentList.action">学生管理</a></li>

        <li class="label">成績管理</li>

        <li><a href="TestList.action">成績登録</a></li>

        <li><a href="TestSearch.action">成績参照</a></li>

        <li><a href="SubjectList.action">科目管理</a></li>

      </ul>
    </nav>

  </c:if>

</div>