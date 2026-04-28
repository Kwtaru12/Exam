<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="css/style.css">
<meta charset="UTF-8">
<title>得点管理システム</title>
</head>
<body>

<h2>科目管理</h2>

<a href="SubjectCreate.action">新規登録</a>

<form method="get">

	<label>学校コード</label>
	<select name="f1">
		<option value="">--------</option>
		<option value="1">1</option>
		<option value="2">2</option>
		<option value="3">3</option>
		<option value="4">4</option>
		<option value="5">5</option>
	</select>

	<label>科目名</label>
	<input type="text" name="f2"/>

	<button type="submit">絞込み</button>

	<div style="color:red;">
		${error}
	</div>

</form>

<c:choose>

	<c:when test="${subjects != null && subjects.size() > 0}">

		<div>検索結果：${subjects.size()}件</div>


<table>

    <tr>
        <th>学校コード</th>
        <th>科目名</th>
        <th>科目コード</th>
        <th></th>
    </tr>

    <c:forEach var="subject" items="${subjects}">
        <tr>
            <td>${subject.school_cd}</td>
            <td>${subject.name}</td>
            <td>${subject.cd}</td>
            <td>
                <a href="SubjectUpdate.action?cd=${subject.cd}">変更</a>
                <a href="SubjectDelete.action?cd=${subject.cd}">削除</a>
            </td>
        </tr>
    </c:forEach>

</table>

	</c:when>

	<c:otherwise>
		<div>科目情報が存在しませんでした。</div>
	</c:otherwise>

</c:choose>

</body>
</html>