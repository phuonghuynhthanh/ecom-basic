<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<h2>Hồ sơ của tôi</h2>

<c:if test="${param.updated != null}">
    <p style="color:green;">Đã cập nhật: ${param.updated}</p>
</c:if>
<c:if test="${param.error != null}">
    <p style="color:red;">Lỗi: ${param.error}</p>
</c:if>

<c:if test="${u == null}">
    <p style="color:red;">Không tìm thấy người dùng.</p>
</c:if>

<c:if test="${u != null}">
    <h3>Thông tin cơ bản</h3>
    <form method="post" enctype="multipart/form-data"
          action="${pageContext.request.contextPath}/account/profile/update">
        <c:if test="${_csrf != null}">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
        </c:if>

        <!-- dev/test: nếu chưa login, giữ userId -->
        <input type="hidden" name="userId" value="${u.id}"/>

        <p>
            <label>Email:</label><br/>
            <input type="email" name="email" value="${u.email}" required/>
        </p>

        <p>
            <label>Họ:</label><br/>
            <input type="text" name="lastName" value="${u.lastName}"/>
        </p>

        <p>
            <label>Tên:</label><br/>
            <input type="text" name="firstName" value="${u.firstName}"/>
        </p>

        <p>
            <label>Họ và tên (fullName):</label><br/>
            <input type="text" name="fullName" value="${u.fullName}" required/>
        </p>

        <p>
            <label>Số điện thoại:</label><br/>
            <input type="text" name="phone" value="${u.phone}"/>
        </p>

        <p>
            <label>Địa chỉ:</label><br/>
            <textarea name="address" rows="3" cols="50">${u.address}</textarea>
        </p>

        <p><b>Avatar hiện tại:</b>
            <c:choose>
                <c:when test="${not empty u.avatar}">
                    ${u.avatar}<br/>
                    <img src="${pageContext.request.contextPath}/images/${u.avatar}" width="120"/>
                    <br/>
                    <label><input type="checkbox" name="removeAvatar" value="true"/> Xóa avatar</label>
                </c:when>
                <c:otherwise>(chưa có)</c:otherwise>
            </c:choose>
        </p>

        <p>
            Chọn avatar mới:
            <input type="file" name="avatarFile" accept="image/*"/>
            <br/><small>Ảnh sẽ lưu tại /resources/images/avatars/${u.id}/</small>
        </p>

        <p><button type="submit">Lưu thông tin</button></p>
    </form>
    <a href="${pageContext.request.contextPath}/account/change-password<c:if test='${not empty u.id}'>?userId=${u.id}</c:if>">
        Đổi mật khẩu
    </a>
</c:if>
