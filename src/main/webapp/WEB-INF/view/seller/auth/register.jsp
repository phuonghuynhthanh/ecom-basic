<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Đăng ký Seller</title>
</head>
<body>
<h2>Form đăng ký Seller</h2>

<c:if test="${not empty error}">
    <div style="color:red">${error}</div>
</c:if>
<c:if test="${not empty success}">
    <div style="color:green">${success}</div>
</c:if>

<p>Trạng thái hiện tại: <b>${currentStatus}</b></p>

<form:form method="post" modelAttribute="sellerForm">
    <table>
        <tr>
            <td>Tên hiển thị (*)</td>
            <td><form:input path="displayName"/></td>
            <td><form:errors path="displayName" cssClass="error"/></td>
        </tr>
        <tr>
            <td>Mô tả</td>
            <td><form:textarea path="description"/></td>
        </tr>
        <tr>
            <td>Địa chỉ lấy hàng</td>
            <td><form:input path="pickupAddress"/></td>
        </tr>
        <tr>
            <td>Địa chỉ trả hàng</td>
            <td><form:input path="returnAddress"/></td>
        </tr>
        <tr>
            <td>Số điện thoại liên hệ</td>
            <td><form:input path="contactPhone"/></td>
        </tr>
        <tr>
            <td>Mã ngân hàng</td>
            <td><form:input path="bankCode"/></td>
        </tr>
        <tr>
            <td>Số tài khoản</td>
            <td><form:input path="bankAccountNo"/></td>
        </tr>
        <tr>
            <td>Tên chủ tài khoản</td>
            <td><form:input path="bankAccountName"/></td>
        </tr>
    </table>

    <input type="submit" value="Gửi đăng ký"/>
</form:form>

</body>
</html>
