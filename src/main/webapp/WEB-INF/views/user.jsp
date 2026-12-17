<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>User ${user.id}</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; background: #f6f7fb; color: #222; }
        .nav a { margin-right: 12px; }
        form.user-form { background: #fff; padding: 16px; border: 1px solid #ddd; max-width: 760px; }
        .row { margin-bottom: 10px; }
        label { display: inline-block; width: 160px; font-weight: bold; }
        input[type=text], input[type=number], input[type=email], input[type=password], select { width: 320px; padding: 6px; }
    </style>
</head>
<body>
<div class="nav">
    <a href="${pageContext.request.contextPath}/cards">Cards</a>
    <a href="${pageContext.request.contextPath}/users">Users</a>
</div>

<h1>Пользователь #${user.id}</h1>

<form class="user-form" method="post" action="${pageContext.request.contextPath}/users/${user.id}/update">
    <div class="row">
        <label for="name">Имя</label>
        <input id="name" type="text" name="name" maxlength="14" required value="<c:out value='${user.name}'/>" />
    </div>
    <div class="row">
        <label for="email">Email</label>
        <input id="email" type="email" name="email" required value="<c:out value='${user.email}'/>" />
    </div>
    <div class="row">
        <label for="age">Возраст</label>
        <input id="age" type="number" name="age" min="0" max="120" required value="${user.age}" />
    </div>
    <div class="row">
        <label for="password">Пароль</label>
        <input id="password" type="password" name="password" minlength="8" required value="<c:out value='${user.password}'/>" />
    </div>
    <div class="row">
        <label for="theme">Тема</label>
        <select id="theme" name="theme">
            <c:forEach var="t" items="${themes}">
                <option value="${t}" <c:if test="${user.theme == t}">selected</c:if>>${t}</option>
            </c:forEach>
        </select>
    </div>
    <div class="row">
        <label for="language">Язык</label>
        <select id="language" name="language">
            <c:forEach var="l" items="${languages}">
                <option value="${l}" <c:if test="${user.language == l}">selected</c:if>>${l}</option>
            </c:forEach>
        </select>
    </div>
    <div class="row">
        <label for="timezone">Часовой пояс</label>
        <select id="timezone" name="timezone">
            <c:forEach var="tz" items="${timezones}">
                <option value="${tz}" <c:if test="${user.timezone == tz}">selected</c:if>>${tz}</option>
            </c:forEach>
        </select>
    </div>
    <div class="actions">
        <button type="submit">Сохранить</button>
    </div>
</form>

<form method="post" action="${pageContext.request.contextPath}/users/${user.id}/delete" style="margin-top:12px;">
    <button type="submit">Удалить пользователя</button>
</form>
</body>
</html>
