<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<h2>Sản phẩm</h2>
<div class="grid">
    <c:forEach var="p" items="${products}">
        <div class="card">
            <a href="${pageContext.request.contextPath}/product/${p.id}">
                <img src="${p.imageUrl}" style="width:100%;height:180px;object-fit:cover"/>
                <h4>${p.name}</h4>
            </a>
            <div class="price">₫${p.price}</div>
            <form method="post" action="${pageContext.request.contextPath}/add-product-to-cart/${p.id}">
                <button type="submit">Thêm vào giỏ</button>
            </form>
        </div>
    </c:forEach>
</div>

<div class="paging">
    <c:forEach var="i" begin="1" end="${totalPages}">
        <a href="?page=${i}&sort=${sort}" class="${i==currentPage ? 'active' : ''}">${i}</a>
    </c:forEach>
</div>
