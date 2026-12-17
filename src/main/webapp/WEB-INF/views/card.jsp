<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Card ${card.id}</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; background: #f6f7fb; color: #222; }
        .nav a { margin-right: 12px; }
        form.card-form { background: #fff; padding: 16px; border: 1px solid #ddd; max-width: 760px; }
        .row { margin-bottom: 10px; }
        label { display: inline-block; width: 160px; font-weight: bold; }
        input[type=text], input[type=number], input[type=datetime-local], select, textarea { width: 320px; padding: 6px; }
        textarea { height: 80px; }
        .muted { color: #666; font-size: 13px; }
        .meta { background:#fff; border:1px solid #ddd; padding:12px; max-width:760px; margin-bottom:16px; }
    </style>
</head>
<body>
<div class="nav">
    <a href="${pageContext.request.contextPath}/cards">Cards</a>
    <a href="${pageContext.request.contextPath}/users">Users</a>
</div>

<h1>Карточка #${card.id}</h1>
<div class="meta">
    <p><strong>Тип:</strong> ${card['class'].simpleName}</p>
    <p><strong>Создано:</strong> ${card.createdAt}</p>
    <p><strong>Пользователь:</strong>
        <c:choose>
            <c:when test="${not empty card.user}">${card.user.id} - <c:out value="${card.user.name}"/></c:when>
            <c:otherwise>не назначен</c:otherwise>
        </c:choose>
    </p>
</div>

<h2>Редактировать</h2>
<form class="card-form" method="post" action="${pageContext.request.contextPath}/cards/${card.id}/update">
    <div class="row">
        <label>Тип</label>
        <c:choose>
            <c:when test="${card['class'].simpleName == 'TodoCard'}">
                <input type="hidden" name="cardType" value="TODO"/>TODO
            </c:when>
            <c:when test="${card['class'].simpleName == 'TaskCard'}">
                <input type="hidden" name="cardType" value="TASK"/>TASK
            </c:when>
            <c:otherwise>
                <input type="hidden" name="cardType" value="GOAL"/>GOAL
            </c:otherwise>
        </c:choose>
        <span class="muted">(тип при редактировании не меняется)</span>
    </div>

    <div class="row">
        <label for="name">Название</label>
        <input id="name" type="text" name="name" maxlength="14" required value="<c:out value='${card.name}'/>" />
    </div>
    <div class="row">
        <label for="content">Описание</label>
        <textarea id="content" name="content" maxlength="499"><c:out value='${card.content}'/></textarea>
    </div>
    <div class="row">
        <label for="userId">Пользователь</label>
        <select id="userId" name="userId">
            <option value="">-- без пользователя --</option>
            <c:forEach var="u" items="${users}">
                <option value="${u.id}" <c:if test="${not empty card.user and card.user.id == u.id}">selected</c:if>>${u.id} - ${u.name} (${u.email})</option>
            </c:forEach>
        </select>
    </div>

    <c:if test="${card['class'].simpleName == 'TodoCard'}">
        <hr/>
        <div class="row"><strong>TODO</strong></div>
        <div class="row">
            <label for="todoStatus">Статус TODO</label>
            <select id="todoStatus" name="todoStatus">
                <c:forEach var="s" items="${todoStatuses}">
                    <option value="${s}" <c:if test="${card.status == s}">selected</c:if>>${s}</option>
                </c:forEach>
            </select>
        </div>
    </c:if>

    <c:if test="${card['class'].simpleName == 'TaskCard'}">
        <hr/>
        <div class="row"><strong>TASK</strong></div>
        <div class="row">
            <label for="deadline">Дедлайн</label>
            <c:set var="deadlineValue" value="${card.deadline != null ? card.deadline.toString() : ''}" />
            <c:if test="${fn:length(deadlineValue) > 16}">
                <c:set var="deadlineValue" value="${fn:substring(deadlineValue, 0, 16)}" />
            </c:if>
            <input id="deadline" type="datetime-local" name="deadline" value="${deadlineValue}" />
        </div>
        <div class="row">
            <label for="taskStatus">Статус TASK</label>
            <select id="taskStatus" name="taskStatus">
                <c:forEach var="s" items="${taskStatuses}">
                    <option value="${s}" <c:if test="${card.status == s}">selected</c:if>>${s}</option>
                </c:forEach>
            </select>
        </div>
    </c:if>

    <c:if test="${card['class'].simpleName == 'GoalCard'}">
        <hr/>
        <div class="row"><strong>GOAL</strong></div>
        <div class="row">
            <label for="category">Категория</label>
            <select id="category" name="category">
                <c:forEach var="categ" items="${categories}">
                    <option value="${categ}" <c:if test="${card.category == categ}">selected</c:if>>${categ}</option>
                </c:forEach>
            </select>
        </div>
        <div class="row">
            <label for="goalStatus">Статус GOAL</label>
            <select id="goalStatus" name="goalStatus">
                <c:forEach var="s" items="${goalStatuses}">
                    <option value="${s}" <c:if test="${card.status == s}">selected</c:if>>${s}</option>
                </c:forEach>
            </select>
        </div>
        <div class="row">
            <label for="goalProgress">Прогресс (0-100)</label>
            <input id="goalProgress" type="number" name="goalProgress" min="0" max="100" value="${card.progress}" />
        </div>
    </c:if>

    <div class="actions">
        <button type="submit">Сохранить</button>
    </div>
</form>

<form method="post" action="${pageContext.request.contextPath}/cards/${card.id}/delete" style="margin-top:12px;">
    <button type="submit">Удалить карточку</button>
</form>
</body>
</html>
