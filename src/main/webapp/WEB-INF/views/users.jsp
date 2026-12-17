<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>LifeBoard - Users</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; background: #f6f7fb; color: #222; }
        .nav a { margin-right: 12px; }
        table { border-collapse: collapse; width: 100%; background: #fff; margin-top: 12px; }
        th, td { border: 1px solid #ddd; padding: 8px; vertical-align: top; }
        th { background: #f0f2f7; text-align: left; }
        form.user-form { background: #fff; padding: 16px; border: 1px solid #ddd; max-width: 760px; }
        .row { margin-bottom: 10px; }
        label { display: inline-block; width: 160px; font-weight: bold; }
        input[type=text], input[type=number], input[type=email], input[type=password], select { width: 320px; padding: 6px; }
        .muted { color: #666; font-size: 13px; }
    </style>
</head>
<body>
<div class="nav">
    <a href="${pageContext.request.contextPath}/cards">Cards</a>
    <a href="${pageContext.request.contextPath}/users">Users</a>
</div>

<h1>Users</h1>
<p class="muted">Пароль хранится как есть (учебный проект) — не используйте реальные пароли.</p>

<h2>Создать пользователя</h2>
<form class="user-form" method="post" action="${pageContext.request.contextPath}/users">
    <div class="row">
        <label for="name">Имя</label>
        <input id="name" type="text" name="name" maxlength="14" required />
    </div>
    <div class="row">
        <label for="email">Email</label>
        <input id="email" type="email" name="email" required />
    </div>
    <div class="row">
        <label for="age">Возраст</label>
        <input id="age" type="number" name="age" min="0" max="120" value="18" required />
    </div>
    <div class="row">
        <label for="password">Пароль</label>
        <input id="password" type="password" name="password" minlength="8" required />
    </div>
    <div class="row">
        <label for="theme">Тема</label>
        <select id="theme" name="theme">
            <c:forEach var="t" items="${themes}">
                <option value="${t}" <c:if test="${t.name() == 'LIGHT'}">selected</c:if>>${t}</option>
            </c:forEach>
        </select>
    </div>
    <div class="row">
        <label for="language">Язык</label>
        <select id="language" name="language">
            <c:forEach var="l" items="${languages}">
                <option value="${l}" <c:if test="${l.name() == 'ENGLISH'}">selected</c:if>>${l}</option>
            </c:forEach>
        </select>
    </div>
    <div class="row">
        <label for="timezone">Часовой пояс</label>
        <select id="timezone" name="timezone">
            <c:forEach var="tz" items="${timezones}">
                <option value="${tz}" <c:if test="${tz.name() == 'UTC_M01'}">selected</c:if>>${tz}</option>
            </c:forEach>
        </select>
    </div>
    <div class="actions">
        <button type="submit">Создать</button>
    </div>
</form>

<h2>Список пользователей</h2>
<table>
    <thead>
    <tr>
        <th>ID</th>
        <th>Имя</th>
        <th>Email</th>
        <th>Возраст</th>
        <th>Тема</th>
        <th>Язык</th>
        <th>Timezone</th>
        <th>Действия</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="u" items="${users}">
        <tr>
            <td>${u.id}</td>
            <td><c:out value="${u.name}"/></td>
            <td><c:out value="${u.email}"/></td>
            <td>${u.age}</td>
            <td>${u.theme}</td>
            <td>${u.language}</td>
            <td>${u.timezone}</td>
            <td>
                <a href="${pageContext.request.contextPath}/users/${u.id}">Открыть</a>
                <form method="post" action="${pageContext.request.contextPath}/users/${u.id}/delete" style="display:inline">
                    <button type="submit">Удалить</button>
                </form>
            </td>
        </tr>
    </c:forEach>
    <c:if test="${empty users}">
        <tr><td colspan="8">Пользователей пока нет</td></tr>
    </c:if>
    </tbody>
</table>
</body>
</html>
