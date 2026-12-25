<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
<link href="<c:url value='/resources/client/css/global.css'/>" rel="stylesheet">
<%-- Bootstrap nạp lại ở đây nên CSS riêng của trang phải đứng sau nó. --%>
<c:if test="${not empty pageCss}"><link href="<c:url value='${pageCss}'/>" rel="stylesheet"></c:if>
<link href="<c:url value='/resources/shared/shop.css'/>" rel="stylesheet">
<link rel="icon" href="<c:url value='/resources/shared/logo.svg'/>">
<c:set var="path" value="${requestScope['jakarta.servlet.forward.servlet_path']}"/>

<a class="skip" href="#content">Tới nội dung chính</a>
<header class="site-head">
    <div class="wide">
        <a class="site-brand" href="<c:url value='/'/>">
            <img src="<c:url value='/resources/shared/logo.svg'/>" alt="" width="38" height="38">ShopSWP
        </a>
        <form class="site-search" action="<c:url value='/products'/>" role="search">
            <input type="search" name="q" value="${fn:escapeXml(param.q)}" placeholder="Tìm sản phẩm hoặc gian hàng" aria-label="Tìm sản phẩm" autocomplete="off">
            <button aria-label="Tìm"><svg aria-hidden="true" width="21" height="21" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="10" cy="10" r="7"/><path d="m15 15 6 6"/></svg></button>
        </form>
        <nav aria-label="Chính">
            <a href="<c:url value='/products'/>" ${path == '/products' ? 'aria-current="page"' : ''}>Sản phẩm</a>
            <c:choose>
                <c:when test="${sessionScope.role == 'SELLER'}"><a href="<c:url value='/seller'/>">Kênh người bán</a></c:when>
                <c:when test="${sessionScope.role == 'ADMIN'}"><a href="<c:url value='/admin'/>">Quản trị</a></c:when>
                <c:otherwise><a href="<c:url value='/seller/register'/>">Mở gian hàng</a></c:otherwise>
            </c:choose>
        </nav>
        <c:choose>
            <c:when test="${not empty sessionScope.fullName}">
                <a class="site-cart" href="<c:url value='/cart'/>" aria-label="Giỏ hàng">
                    <i class="fas fa-shopping-cart" aria-hidden="true"></i>
                    <span class="cart-count" ${empty sessionScope.cartCount || sessionScope.cartCount == 0 ? 'hidden' : ''}>${not empty sessionScope.cartCount ? sessionScope.cartCount : 0}</span>
                </a>
                <div class="dropdown">
                    <button class="site-user" type="button" data-bs-toggle="dropdown" aria-expanded="false" aria-label="Tài khoản của ${fn:escapeXml(sessionScope.fullName)}">
                        <c:choose>
                            <c:when test="${not empty sessionScope.avatar}"><img src="<c:url value='/images/${sessionScope.avatar}'/>" alt=""></c:when>
                            <c:otherwise>${fn:toUpperCase(fn:substring(sessionScope.fullName, 0, 1))}</c:otherwise>
                        </c:choose>
                    </button>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li class="site-name"><c:out value="${sessionScope.fullName}"/></li>
                        <li><a class="dropdown-item" href="<c:url value='/account/profile'/>">Hồ sơ</a></li>
                        <li><a class="dropdown-item" href="<c:url value='/orders'/>">Đơn hàng của tôi</a></li>
                        <li><a class="dropdown-item" href="<c:url value='/orders/reviews'/>">Đánh giá sản phẩm đã mua</a></li>
                        <li><form method="post" action="<c:url value='/logout'/>"><button class="dropdown-item">Đăng xuất</button></form></li>
                    </ul>
                </div>
            </c:when>
            <c:otherwise>
                <div class="site-auth">
                    <a href="<c:url value='/login'/>">Đăng nhập</a>
                    <a class="cta" href="<c:url value='/register'/>">Đăng ký</a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</header>
<div id="content" tabindex="-1"></div>

<script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="<c:url value='/resources/client/js/auth-utils.js'/>"></script>
<script>
    window.updateCartBadge = async function () {
        const page = new DOMParser().parseFromString(await (await fetch(location.href)).text(), 'text/html');
        const count = page.querySelector('.cart-count')?.textContent.trim() ?? '0';
        document.querySelectorAll('.cart-count').forEach(b => { b.textContent = count; b.hidden = !Number(count); });
    };
</script>
