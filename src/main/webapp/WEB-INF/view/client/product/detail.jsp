<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<h2>${product.name}</h2>
<img src="${product.imageUrl}" width="300"/>
<p>${product.description}</p>

<form method="post" action="${pageContext.request.contextPath}/add-product-from-view-detail">
    <input type="hidden" name="id" value="${product.id}"/>

    <c:if test="${not empty variants}">
        <label>Biến thể</label>
        <select name="variantId">
            <c:forEach var="v" items="${variants}">
                <option value="${v.id}">
                        ${v.name} - ₫<c:out value="${v.price != null ? v.price : product.price}"/>
                </option>
            </c:forEach>
        </select>
    </c:if>

    <label>Số lượng</label>
    <input type="number" name="quantity" value="1" min="1" />
    <button type="submit">Thêm vào giỏ</button>
</form>
