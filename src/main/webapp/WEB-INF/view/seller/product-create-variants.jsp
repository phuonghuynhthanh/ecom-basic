<%--<%@ page contentType="text/html; charset=UTF-8" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>--%>

<%--<h2>Tạo sản phẩm (Bước 2 - Biến thể)</h2>--%>

<%--<form method="post" enctype="multipart/form-data"--%>
<%--      action="${pageContext.request.contextPath}/seller/products/create">--%>
<%--    <c:if test="${_csrf != null}">--%>
<%--        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>--%>
<%--    </c:if>--%>

<%--    <!-- Giữ toàn bộ dữ liệu từ B1 -->--%>
<%--    <input type="hidden" name="shopId" value="${form.shopId}"/>--%>
<%--    <input type="hidden" name="name" value="${form.name}"/>--%>
<%--    <input type="hidden" name="description" value="${form.description}"/>--%>
<%--    <input type="hidden" name="hasVariants" value="true"/>--%>

<%--    <c:forEach items="${form.categoryIds}" var="cid">--%>
<%--        <input type="hidden" name="categoryIds" value="${cid}"/>--%>
<%--    </c:forEach>--%>

<%--    <!-- Ảnh sản phẩm đã upload ở B1, truyền lại -->--%>
<%--    <c:forEach items="${imageUrls}" var="img">--%>
<%--        <input type="hidden" name="imageUrls" value="${img}"/>--%>
<%--    </c:forEach>--%>

<%--    <!-- Thông tin nhóm để server tái dựng option groups -->--%>
<%--    <input type="hidden" name="group1Name" value="${form.group1Name}"/>--%>
<%--    <input type="hidden" name="group1Values" value="${form.group1Values}"/>--%>
<%--    <input type="hidden" name="group2Name" value="${form.group2Name}"/>--%>
<%--    <input type="hidden" name="group2Values" value="${form.group2Values}"/>--%>

<%--    <p><b>Sản phẩm:</b> ${form.name}</p>--%>
<%--    <p><b>Biến thể tạo được:</b></p>--%>

<%--    <table border="1" cellpadding="6" cellspacing="0">--%>
<%--        <tr>--%>
<%--            <th>Tổ hợp</th>--%>
<%--            <th>Giá</th>--%>
<%--            <th>Ảnh biến thể (tuỳ chọn)</th>--%>
<%--        </tr>--%>
<%--        <c:forEach items="${variantRows}" var="row" varStatus="st">--%>
<%--            <tr>--%>
<%--                <td>--%>
<%--                        ${row.display}--%>
<%--                    <!-- truyền group/value theo hàng -->--%>
<%--                    <input type="hidden" name="v_g1_name" value="${row.g1Name}"/>--%>
<%--                    <input type="hidden" name="v_g1_value" value="${row.g1Value}"/>--%>
<%--                    <input type="hidden" name="v_g2_name" value="${row.g2Name}"/>--%>
<%--                    <input type="hidden" name="v_g2_value" value="${row.g2Value}"/>--%>
<%--                </td>--%>
<%--                <td>--%>
<%--                    <input type="number" step="0.01" name="v_price" placeholder="VD: 150000"/>--%>
<%--                </td>--%>
<%--                <td>--%>
<%--                    <input type="file" name="v_image" accept="image/*"/>--%>
<%--                </td>--%>
<%--            </tr>--%>
<%--        </c:forEach>--%>
<%--    </table>--%>

<%--    <p style="margin-top:12px;">--%>
<%--        <button type="submit">Lưu sản phẩm</button>--%>
<%--    </p>--%>
<%--</form>--%>
