<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <!DOCTYPE html>
            <html lang="vi">

            <head>
                <meta charset="UTF-8" />
                <title>Sản phẩm</title>
                <meta name="viewport" content="width=device-width, initial-scale=1" />
                <style>
                    :root {
                        --card-shadow: 0 2px 10px rgba(0, 0, 0, .06)
                    }

                    body {
                        font-family: system-ui, -apple-system, Segoe UI, Roboto, Helvetica, Arial, sans-serif;
                        background: #fafafa;
                        margin: 0
                    }

                    .container {
                        max-width: 1160px;
                        margin: 0 auto;
                        padding: 16px
                    }

                    .toolbar {
                        display: flex;
                        gap: 8px;
                        align-items: center;
                        justify-content: space-between;
                        margin: 8px 0 16px
                    }

                    .sort a {
                        display: inline-block;
                        padding: 8px 10px;
                        border: 1px solid #eee;
                        border-radius: 8px;
                        background: #fff;
                        text-decoration: none;
                        color: #333
                    }

                    .sort a.active {
                        border-color: #ee4d2d;
                        color: #ee4d2d
                    }

                    .grid {
                        display: grid;
                        grid-template-columns: repeat(4, 1fr);
                        gap: 16px
                    }

                    @media (max-width:1024px) {
                        .grid {
                            grid-template-columns: repeat(3, 1fr)
                        }
                    }

                    @media (max-width:768px) {
                        .grid {
                            grid-template-columns: repeat(2, 1fr)
                        }
                    }

                    .card {
                        background: #fff;
                        border-radius: 12px;
                        box-shadow: var(--card-shadow);
                        overflow: hidden;
                        display: flex;
                        flex-direction: column
                    }

                    .thumb {
                        aspect-ratio: 1/1;
                        background: #f2f2f2;
                        display: block;
                        overflow: hidden
                    }

                    .thumb img {
                        width: 100%;
                        height: 100%;
                        object-fit: cover;
                        display: block;
                        transition: transform .25s
                    }

                    .card:hover .thumb img {
                        transform: scale(1.04)
                    }

                    .content {
                        padding: 10px 12px;
                        display: flex;
                        flex-direction: column;
                        gap: 8px;
                        flex: 1
                    }

                    .name {
                        font-size: 14px;
                        line-height: 1.35;
                        height: 38px;
                        overflow: hidden
                    }

                    .price {
                        color: #ee4d2d;
                        font-weight: 700
                    }

                    .actions {
                        display: flex;
                        gap: 8px;
                        margin-top: auto
                    }

                    .btn {
                        flex: 1;
                        text-align: center;
                        padding: 8px 10px;
                        border-radius: 8px;
                        border: 1px solid #eee;
                        background: #fff;
                        color: #333;
                        text-decoration: none
                    }

                    .btn.primary {
                        background: #ee4d2d;
                        border-color: #ee4d2d;
                        color: #fff
                    }

                    .pager {
                        display: flex;
                        gap: 6px;
                        justify-content: center;
                        margin: 20px 0
                    }

                    .pager a {
                        padding: 8px 12px;
                        border: 1px solid #eee;
                        border-radius: 8px;
                        text-decoration: none;
                        color: #333;
                        background: #fff
                    }

                    .pager a.active {
                        background: #ee4d2d;
                        color: #fff;
                        border-color: #ee4d2d
                    }
                </style>
            </head>

            <body>
                <div class="container">
                    <div class="toolbar">
                        <h2 style="margin:0">Tất cả sản phẩm</h2>
                        <div class="sort">
                            <a href="<c:url value='/products'><c:param name='page' value='${currentPage}'/></c:url>"
                                class="<c:out value='${empty sort ? " active" : "" }' />">Mặc định</a>
                            <a href="<c:url value='/products'><c:param name='page' value='${currentPage}'/><c:param name='sort' value='gia-tang-dan'/></c:url>"
                                class="<c:out value='${sort == " gia-tang-dan" ? "active" : "" }' />">Giá ↑</a>
                            <a href="<c:url value='/products'><c:param name='page' value='${currentPage}'/><c:param name='sort' value='gia-giam-dan'/></c:url>"
                                class="<c:out value='${sort == " gia-giam-dan" ? "active" : "" }' />">Giá ↓</a>
                        </div>
                    </div>

                    <div class="grid">
                        <c:forEach var="p" items="${products}">
                            <div class="card">
                                <a class="thumb" href="<c:url value='/product/${p.id}'/>">
                                    <c:choose>
                                        <c:when test="${not empty p.imageUrl}">
                                            <img src="${pageContext.request.contextPath}/images/${p.imageUrl}"
                                                alt="${p.name}" />
                                        </c:when>
                                        <c:otherwise>
                                            <img src="https://via.placeholder.com/600x600?text=No+Image"
                                                alt="${p.name}" />
                                        </c:otherwise>
                                    </c:choose>
                                </a>
                                <div class="content">
                                    <div class="name">${p.name}</div>
                                    <div class="price">
                                        <c:choose>
                                            <c:when
                                                test="${p.priceMin != null && p.priceMax != null && p.priceMin ne p.priceMax}">
                                                <fmt:formatNumber value="${p.priceMin}" type="number"
                                                    maxFractionDigits="0" />đ –
                                                <fmt:formatNumber value="${p.priceMax}" type="number"
                                                    maxFractionDigits="0" />đ
                                            </c:when>
                                            <c:otherwise>
                                                <fmt:formatNumber value="${p.price}" type="number"
                                                    maxFractionDigits="0" />đ
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                    <div class="actions">
                                        <a class="btn" href="<c:url value='/product/${p.id}'/>">Xem chi tiết</a>
                                        <form action="<c:url value='/add-product-to-cart/${p.id}'/>" method="post"
                                            style="margin:0;flex:1">
                                            <button class="btn primary" type="submit">Thêm giỏ</button>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>

                    <c:if test="${totalPages > 1}">
                        <div class="pager">
                            <c:forEach var="i" begin="1" end="${totalPages}">
                                <a href="<c:url value='/products'>
                    <c:param name='page' value='${i}'/>
                    <c:if test='${not empty sort}'><c:param name='sort' value='${sort}'/></c:if>
                 </c:url>" class="<c:out value='${i == currentPage ? " active" : "" }' />">${i}</a>
                            </c:forEach>
                        </div>
                    </c:if>
                </div>
            </body>

            </html>