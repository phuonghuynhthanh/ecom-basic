<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<footer class="site-foot">
    <div class="wide">
        <p><strong>ShopSWP</strong>Nhiều gian hàng, một giỏ hàng.</p>
        <nav aria-label="Chân trang">
            <a href="<c:url value='/products'/>">Tất cả sản phẩm</a>
            <a href="<c:url value='/orders'/>">Đơn hàng của tôi</a>
            <a href="<c:url value='/account/profile'/>">Tài khoản</a>
            <a href="<c:url value='/seller/register'/>">Mở gian hàng</a>
        </nav>
        <p>Thanh toán khi nhận hàng hoặc qua VNPay.<br>Phí giao hàng hiện ở bước thanh toán.</p>
    </div>
</footer>
