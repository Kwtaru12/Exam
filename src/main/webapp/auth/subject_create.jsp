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

<h2>科目登録</h2>

<!-- エラーメッセージ -->
<div style="color:red;">
	${errors.cd}
</div>
<div style="color:red;">
	${errors.name}
</div>

<form action="SubjectCreateExecute.action" method="post">

	<table>

		<tr>
			<th>科目コード</th>
			<td>
				<input type="text" name="cd" value="${param.cd}">
			</td>
		</tr>

		<tr>
			<th>科目名</th>
			<td>
				<input type="text" name="name" value="${param.name}">
			</td>
		</tr>

	</table>

	<br>

	<button type="submit">登録</button>

</form>

<br>

<a href="SubjectList.action">戻る</a>

</body>
</html>