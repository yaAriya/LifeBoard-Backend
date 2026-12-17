<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>LifeBoard - Cards</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; background: #f6f7fb; color: #222; }
        h1, h2 { margin-bottom: 8px; }
        .nav a { margin-right: 12px; }
        table { border-collapse: collapse; width: 100%; background: #fff; margin-top: 12px; }
        th, td { border: 1px solid #ddd; padding: 8px; vertical-align: top; }
        th { background: #f0f2f7; text-align: left; }
        form.card-form { background: #fff; padding: 16px; border: 1px solid #ddd; max-width: 760px; }
        .row { margin-bottom: 10px; }
        label { display: inline-block; width: 160px; font-weight: bold; }
        input[type=text], input[type=number], input[type=datetime-local], input[type=password], select, textarea { width: 320px; padding: 6px; }
        textarea { height: 80px; }
        .actions { margin-top: 12px; }
        button { padding: 8px 14px; cursor: pointer; }
        .muted { color: #666; font-size: 13px; }
        .error { color: #b00020; }
    </style>
</head>
<body>
<div class="nav">
    <a href="${pageContext.request.contextPath}/cards">Cards</a>
    <a href="${pageContext.request.contextPath}/users">Users</a>
</div>

<h1>Cards</h1>
<p class="muted">Серверный JSP-интерфейс. Создавайте пользователей, затем карточки.</p>

<h2>Создать карточку</h2>
<form class="card-form" method="post" action="${pageContext.request.contextPath}/cards">
    <div class="row">
        <label for="cardType">Тип</label>
        <select id="cardType" name="cardType" required>
            <c:forEach var="t" items="${cardTypes}">
                <option value="${t}">${t}</option>
            </c:forEach>
        </select>
    </div>
    <div class="row">
        <label for="name">Название</label>
        <input id="name" type="text" name="name" maxlength="14" required />
        <span class="muted">до 14 символов</span>
    </div>
    <div class="row">
        <label for="content">Описание</label>
        <textarea id="content" name="content" maxlength="499"></textarea>
    </div>
    <div class="row">
        <label for="userId">Пользователь</label>
        <select id="userId" name="userId">
            <option value="">-- без пользователя --</option>
            <c:forEach var="u" items="${users}">
                <option value="${u.id}">${u.id} - ${u.name} (${u.email})</option>
            </c:forEach>
        </select>
    </div>

    <hr/>
    <div class="row"><strong>TODO</strong></div>
    <div class="row">
        <label for="todoStatus">Статус TODO</label>
        <select id="todoStatus" name="todoStatus">
            <option value="">--</option>
            <c:forEach var="s" items="${todoStatuses}">
                <option value="${s}">${s}</option>
            </c:forEach>
        </select>
    </div>

    <hr/>
    <div class="row"><strong>TASK</strong></div>
    <div class="row">
        <label for="deadline">Дедлайн</label>
        <input id="deadline" type="datetime-local" name="deadline" />
    </div>
    <div class="row">
        <label for="taskStatus">Статус TASK</label>
        <select id="taskStatus" name="taskStatus">
            <option value="">--</option>
            <c:forEach var="s" items="${taskStatuses}">
                <option value="${s}">${s}</option>
            </c:forEach>
        </select>
    </div>

    <hr/>
    <div class="row"><strong>GOAL</strong></div>
    <div class="row">
        <label for="category">Категория</label>
        <select id="category" name="category">
            <option value="">--</option>
            <c:forEach var="categ" items="${categories}">
                <option value="${categ}">${categ}</option>
            </c:forEach>
        </select>
    </div>
    <div class="row">
        <label for="goalStatus">Статус GOAL</label>
        <select id="goalStatus" name="goalStatus">
            <option value="">--</option>
            <c:forEach var="s" items="${goalStatuses}">
                <option value="${s}">${s}</option>
            </c:forEach>
        </select>
    </div>
    <div class="row">
        <label for="goalProgress">Прогресс (0-100)</label>
        <input id="goalProgress" type="number" name="goalProgress" min="0" max="100" value="0" />
    </div>

    <div class="actions">
        <button type="submit">Создать</button>
    </div>
</form>

<h2>Список карточек</h2>
<table>
    <thead>
    <tr>
        <th>ID</th>
        <th>Тип</th>
        <th>Название</th>
        <th>Описание</th>
        <th>Пользователь</th>
        <th>Создано</th>
        <th>Действия</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="card" items="${cards}">
        <tr>
            <td>${card.id}</td>
            <td>${card['class'].simpleName}</td>
            <td><c:out value="${card.name}"/></td>
            <td><c:out value="${card.content}"/></td>
            <td>
                <c:if test="${not empty card.user}">
                    ${card.user.id} - <c:out value="${card.user.name}"/>
                </c:if>
            </td>
            <td>${card.createdAt}</td>
            <td>
                <a href="${pageContext.request.contextPath}/cards/${card.id}">Открыть</a>
                <form method="post" action="${pageContext.request.contextPath}/cards/${card.id}/delete" style="display:inline">
                    <button type="submit">Удалить</button>
                </form>
            </td>
        </tr>
    </c:forEach>
    <c:if test="${empty cards}">
        <tr><td colspan="7">Карточек пока нет</td></tr>
    </c:if>
    </tbody>
</table>
</body>
</html>
