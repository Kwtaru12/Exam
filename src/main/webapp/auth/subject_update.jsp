<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>得点管理システム</title>
</head>
<body>

<h2>科目情報変更</h2>

<form action="SubjectUpdateExecute.action" method="post">

	<div>
		<label>科目コード</label><br>
		<input type="text" name="cd" value="${cd}" readonly />
	</div>

	<div>
		<label>科目名</label><br>
		<input type="text" name="name"
			value="${name}" required maxlength="30" />
	</div>

	<div>
		<label>学校コード</label><br>
		<input type="text" name="school_cd"
			value="${school_cd}" readonly />
	</div>

	<br>

	<button type="submit">変更</button>

</form>

<br>

<a href="SubjectList.action">戻る</a>

</body>
</html>