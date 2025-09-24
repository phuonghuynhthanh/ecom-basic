<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Duyệt yêu cầu Seller</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; }
        table { width: 100%; border-collapse: collapse; margin-top: 16px; }
        th, td { border: 1px solid #ddd; padding: 8px; }
        th { background: #f6f6f6; text-align: left; }
        .msg { padding: 10px; border-radius: 6px; margin-bottom: 12px; }
        .msg-success { background: #eaf7ea; border: 1px solid #8fd18f; }
        .msg-error { background: #fde8e8; border: 1px solid #f28b82; }
        form { display:inline-block; margin:0 4px; }
        button { padding: 6px 10px; cursor: pointer; }
    </style>
</head>
<body>
<h2>Danh sách yêu cầu Seller (PENDING)</h2>

<c:if test="${not empty success}">
    <div class="msg msg-success">${success}</div>
</c:if>
<c:if test="${not empty error}">
    <div class="msg msg-error">${error}</div>
</c:if>

<table>
    <thead>
    <tr>
        <th>Shop ID</th>
        <th>User ID</th>
        <th>Tên shop</th>
        <th>Mô tả</th>
        <th>SĐT</th>
        <th>Ngân hàng</th>
        <th>Thao tác</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="s" items="${pending}">
        <tr>
            <td><c:out value="${s.id}"/></td>
            <td><c:out value="${s.user.id}"/></td>
            <td><c:out value="${s.displayName}"/></td>
            <td><c:out value="${s.description}"/></td>
            <td><c:out value="${s.contactPhone}"/></td>
            <td><c:out value="${s.bankCode}"/> - <c:out value="${s.bankAccountNo}"/></td>
            <td>
                <form method="post" action="${pageContext.request.contextPath}/admin/seller/${s.id}/approve">
                    <c:if test="${_csrf != null}">
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                    </c:if>
                    <button type="submit">Approve</button>
                </form>
                <form method="post" action="${pageContext.request.contextPath}/admin/seller/${s.id}/reject">
                    <c:if test="${_csrf != null}">
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                    </c:if>
                    <button type="submit">Reject</button>
                </form>
            </td>
        </tr>
    </c:forEach>
    <c:if test="${empty pending}">
        <tr><td colspan="7" style="text-align:center;color:#777;">Không có yêu cầu nào.</td></tr>
    </c:if>
    </tbody>
</table>
</body>
</html>
