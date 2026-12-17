<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Ошибка</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; background: #f6f7fb; color: #222; }
        .box { background: #fff; border: 1px solid #e0b4b4; padding: 16px; max-width: 720px; }
        .msg { color: #b00020; font-weight: bold; }
        a { margin-right: 12px; }
    </style>
</head>
<body>
<div class="box">
    <h1>Ошибка</h1>
    <p class="msg"><c:out value="${errorMessage}"/></p>
    <p>
        <a href="${pageContext.request.contextPath}/cards">К карточкам</a>
        <a href="${pageContext.request.contextPath}/users">К пользователям</a>
    </p>
</div>
</body>
</html>
