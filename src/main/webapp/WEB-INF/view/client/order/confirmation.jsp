<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<fmt:setLocale value="vi_VN"/>

<div class="container py-5">
    <h3>Xác nhận đơn hàng</h3>

    <c:if test="${not empty error}">
        <div class="alert alert-danger">${error}</div>
    </c:if>

    <div class="card">
        <div class="card-body">
            <p>Mã đơn: <strong>#${order.id}</strong></p>
            <p>Trạng thái: <strong>${order.orderStatus}</strong></p>
            <p>Người nhận: ${order.receiverName} - ${order.receiverPhone}</p>
            <p>Địa chỉ: ${order.receiverAddress}, ${order.receiverWard}, ${order.receiverDistrict}, ${order.receiverProvince}</p>
            <hr/>
            <p>Tổng tiền hàng: <fmt:formatNumber value="${order.itemsTotal}" type="currency"/></p>
            <p>Phí vận chuyển: <fmt:formatNumber value="${order.shippingFee}" type="currency"/></p>
            <h5>Tổng thanh toán: <fmt:formatNumber value="${order.totalAmount}" type="currency"/></h5>
        </div>
    </div>

    <a href="<c:url value='/'/>" class="btn btn-primary mt-3">Tiếp tục mua sắm</a>
</div>
