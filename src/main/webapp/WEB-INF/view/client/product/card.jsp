<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%-- Thẻ sản phẩm, dùng biến request `p` do trang gọi đặt. --%>
<fmt:setLocale value="vi_VN"/>
<c:set var="sold" value="${productSoldCounts[p.id]}"/>
<article class="item">
    <a href="<c:url value='/product/${p.id}'/>">
        <img src="<c:url value='/images/${p.imageUrl}'/>" alt="" loading="lazy" width="300" height="300">
        <h3><c:out value="${p.name}"/></h3>
        <p class="stall-label" data-stall="${p.shop.id mod 6}"><c:out value="${p.shop.displayName}"/></p>
        <strong><fmt:formatNumber value="${not empty p.priceMin ? p.priceMin : p.price}" maxFractionDigits="0"/> đ<c:if test="${not empty p.priceMax && p.priceMax > p.priceMin}"> - <fmt:formatNumber value="${p.priceMax}" maxFractionDigits="0"/> đ</c:if></strong>
        <small><c:choose><c:when test="${productReviewCounts[p.id] > 0}"><i class="fas fa-star" aria-hidden="true"></i> <fmt:formatNumber value="${productRatings[p.id]}" maxFractionDigits="1"/> (${productReviewCounts[p.id]} đánh giá)</c:when><c:otherwise>Chưa có đánh giá</c:otherwise></c:choose><c:if test="${sold > 0}">, đã bán ${sold}</c:if></small>
    </a>
</article>
