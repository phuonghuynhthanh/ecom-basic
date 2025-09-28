<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<h2>Danh sách sản phẩm của shop
    <c:choose>
        <c:when test="${shop != null}">[${shop.id}] ${shop.displayName}</c:when>
        <c:otherwise>(ID: ${shopId})</c:otherwise>
    </c:choose>
</h2>

<form method="get" action="${pageContext.request.contextPath}/seller/products">
    <input type="hidden" name="shopId" value="${shopId}"/>
    <label>
        <input type="checkbox" name="showDeleted" value="true" <c:if test="${showDeleted}">checked</c:if> />
        Hiển thị cả sản phẩm đã xóa mềm
    </label>
    <button type="submit">Áp dụng</button>
</form>

<p>
    <a href="${pageContext.request.contextPath}/seller/products/create?shopId=${shopId}">+ Thêm sản phẩm mới</a>
</p>

<c:if test="${empty products}">
    <p>(Chưa có sản phẩm)</p>
</c:if>

<c:if test="${not empty products}">
    <table border="1" cellpadding="6" cellspacing="0">
        <tr>
            <th>ID</th>
            <th>Tên</th>
            <th>Ảnh</th>
            <th>Giá hiển thị</th>
            <th>Biến thể?</th>
            <th>Trạng thái</th>
            <th>Đã xóa mềm?</th>
            <th>Hành động</th>
        </tr>
        <c:forEach items="${products}" var="p">
            <tr>
                <td>${p.id}</td>
                <td>${p.name}</td>
                <td>
                    <c:if test="${not empty p.imageUrl}">
                        <img src="${pageContext.request.contextPath}/resources/images/${p.imageUrl}" width="80"/>
                    </c:if>
                </td>
                <td>
                    <c:choose>
                        <c:when test="${p.hasVariants}">${p.priceMin} - ${p.priceMax}</c:when>
                        <c:otherwise>${p.price}</c:otherwise>
                    </c:choose>
                </td>
                <td><c:out value="${p.hasVariants ? 'Có' : 'Không'}"/></td>
                <td><c:out value="${p.status}"/></td>
                <td><c:out value="${p.deleted ? 'Có' : 'Không'}"/></td>
                <td>
                    <!-- Sửa -->
                    <a href="${pageContext.request.contextPath}/seller/products/${p.id}/edit">Sửa</a>

                    <!-- Toggle bán (ACTIVE/INACTIVE). Nếu đang xóa mềm, chỉ có thể về INACTIVE -->
                    <form method="post" action="${pageContext.request.contextPath}/seller/products/${p.id}/toggle-status"
                          style="display:inline;">
                        <c:if test="${_csrf != null}">
                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                        </c:if>
                        <input type="hidden" name="shopId" value="${shopId}"/>
                        <input type="hidden" name="showDeleted" value="${showDeleted}"/>
                        <button type="submit">
                            <c:choose>
                                <c:when test="${p.status == 'ACTIVE'}">Tắt bán</c:when>
                                <c:otherwise>Bật bán</c:otherwise>
                            </c:choose>
                        </button>
                    </form>

                    <!-- Toggle xóa mềm / khôi phục -->
                    <form method="post" action="${pageContext.request.contextPath}/seller/products/${p.id}/toggle-delete"
                          style="display:inline;"
                          onsubmit="return confirm('Bạn có chắc muốn ${p.deleted ? 'khôi phục' : 'xóa mềm'} sản phẩm này?');">
                        <c:if test="${_csrf != null}">
                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                        </c:if>
                        <input type="hidden" name="shopId" value="${shopId}"/>
                        <input type="hidden" name="showDeleted" value="${showDeleted}"/>
<%--                        <button type="submit">--%>
<%--                            <c:choose>--%>
<%--                                <c:when test="${p.deleted}">Khôi phục</c:when>--%>
<%--                                <c:otherwise>Xóa mềm</c:otherwise>--%>
<%--                            </c:choose>--%>
<%--                        </button>--%>
                    </form>
                </td>
            </tr>
        </c:forEach>
    </table>
</c:if>
