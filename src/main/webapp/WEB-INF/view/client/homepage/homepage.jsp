<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ShopSWP, sàn mua bán nhiều gian hàng</title>
</head>
<body>
<jsp:include page="../layout/header.jsp"/>
<fmt:setLocale value="vi_VN"/>
<main>
    <section class="home-open">
        <div class="wide">
            <div>
                <h1>Nhiều gian hàng,<br>một giỏ hàng.</h1>
                <p>Chọn từ nhiều gian hàng, thanh toán một lần và theo dõi từng đơn.</p>
                <div class="home-act">
                    <a class="cta" href="<c:url value='/products'/>">Xem sản phẩm <i class="fas fa-arrow-right" aria-hidden="true"></i></a>
                    <a href="<c:url value='/seller/register'/>">Mở gian hàng</a>
                </div>
            </div>
            <%@ include file="market.jsp" %>
        </div>
    </section>

    <section class="wide home-block">
        <h2>Dạo quanh các gian hàng</h2>
        <div class="stalls">
            <c:forEach items="${topShops}" var="shop">
                <article class="stall" data-stall="${shop.id mod 6}">
                    <div>
                        <h3><c:out value="${shop.displayName}"/></h3>
                        <p><c:out value="${shop.description}"/></p>
                        <c:choose>
                            <c:when test="${empty shop.products}">
                                <span class="stall-empty">Chưa có sản phẩm</span>
                            </c:when>
                            <c:otherwise>
                                <a href="<c:url value='/products'><c:param name='q' value='${shop.displayName}'/></c:url>">Xem ${shop.products.size()} sản phẩm <i class="fas fa-arrow-right" aria-hidden="true"></i></a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <c:if test="${not empty shop.products}">
                        <ul>
                            <c:forEach items="${shop.products}" var="sp" end="2">
                                <li><img src="<c:url value='/images/${sp.imageUrl}'/>" alt="" width="110" height="110" loading="lazy"></li>
                            </c:forEach>
                        </ul>
                    </c:if>
                </article>
            </c:forEach>
        </div>
    </section>

    <c:if test="${not empty heroProducts}">
        <section class="wide home-block">
            <h2>Sản phẩm từ các gian hàng</h2>
            <ul class="home-pile">
                <c:forEach items="${heroProducts}" var="h">
                    <li><a href="<c:url value='/product/${h.id}'/>"><img src="<c:url value='/images/${h.imageUrl}'/>" alt="<c:out value='${h.name}'/>" width="260" height="260">
                        <strong><fmt:formatNumber value="${not empty h.priceMin ? h.priceMin : h.price}" maxFractionDigits="0"/> đ</strong>
                    </a></li>
                </c:forEach>
            </ul>
        </section>
    </c:if>

    <section class="wide home-block" id="products">
        <div class="home-title">
            <h2>Đang bán</h2>
            <a href="<c:url value='/products'/>">Tất cả sản phẩm</a>
        </div>
        <div class="items">
            <c:forEach items="${products}" var="product">
                <c:set var="p" value="${product}" scope="request"/>
                <jsp:include page="../product/card.jsp"/>
            </c:forEach>
        </div>
    </section>
</main>
<jsp:include page="../layout/footer.jsp"/>
</body>
</html>
