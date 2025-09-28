<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<h2>Đổi mật khẩu</h2>

<c:if test="${not empty msg}">
    <p style="color:<c:out value='${empty error ? "green" : "red"}'/>;">
            ${msg}
    </p>
</c:if>

<form method="post" action="${pageContext.request.contextPath}/account/change-password">
    <c:if test="${_csrf != null}">
        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
    </c:if>

    <!-- DEV: giữ userId nếu không đăng nhập -->
    <c:if test="${not empty userId}">
        <input type="hidden" name="userId" value="${userId}"/>
    </c:if>

    <p>
        <label>Mật khẩu hiện tại:</label><br/>
        <input type="password" name="currentPassword" required/>
        <c:if test="${error == 'pw_current'}">
            <br/><small style="color:red;">Mật khẩu hiện tại không đúng.</small>
        </c:if>
    </p>

    <p>
        <label>Mật khẩu mới (>= 8 ký tự):</label><br/>
        <input type="password" name="newPassword" required minlength="8"/>
        <c:if test="${error == 'pw_short'}">
            <br/><small style="color:red;">Mật khẩu mới phải có ít nhất 8 ký tự.</small>
        </c:if>
    </p>

    <p>
        <label>Nhập lại mật khẩu mới:</label><br/>
        <input type="password" name="confirmPassword" required minlength="8"/>
        <c:if test="${error == 'pw_confirm'}">
            <br/><small style="color:red;">Mật khẩu xác nhận không khớp.</small>
        </c:if>
    </p>

    <p>
        <button type="submit">Đổi mật khẩu</button>
        &nbsp;&nbsp;
        <a href="${pageContext.request.contextPath}/account/profile<c:if test='${not empty userId}'>?userId=${userId}</c:if>">
            Về hồ sơ
        </a>
    </p>
</form>
