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

<h2>科目削除確認</h2>

<p>以下の科目を削除しますか？</p>

<table border="1">
    <tr>
        <th>科目コード</th>
        <td>${subject.cd}</td>
    </tr>
    <tr>
        <th>科目名</th>
        <td>${subject.name}</td>
    </tr>
</table>

<br>

<form action="SubjectDeleteExecute.action" method="post">

    <!-- 削除対象を渡す -->
    <input type="hidden" name="cd" value="${subject.cd}" />

    <button type="submit">削除する</button>
</form>

<br>

<a href="SubjectList.action">戻る</a>

</body>
</html>