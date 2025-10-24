<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="seller-card">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h5 class="card-title mb-0">Chi tiết đơn hàng #${order.id}</h5>
        <a href="<c:url value='/seller/orders'/>" class="btn btn-outline-secondary btn-sm">
            <i class="fas fa-arrow-left"></i> Quay lại danh sách
        </a>
    </div>

    <!-- Order Info -->
    <div class="row g-3 mb-3">
        <div class="col-md-6">
            <div class="p-3 border rounded h-100">
                <h6 class="mb-2">Thông tin khách hàng</h6>
                <div><strong>Tên:</strong> <c:out value='${order.user != null ? order.user.fullName : "Khách hàng"}'/></div>
                <div><strong>Điện thoại:</strong> <c:out value='${order.receiverPhone}'/></div>
            </div>
        </div>
        <div class="col-md-6">
            <div class="p-3 border rounded h-100">
                <h6 class="mb-2">Vận chuyển</h6>
                <div><strong>Người nhận:</strong> <c:out value='${order.receiverName}'/></div>
                <div><strong>Địa chỉ:</strong>
                    <c:out value='${order.receiverAddress}'/>,
                    <c:out value='${order.receiverWard}'/>,
                    <c:out value='${order.receiverDistrict}'/>,
                    <c:out value='${order.receiverProvince}'/>
                </div>
            </div>
        </div>
    </div>

    <div class="row g-3 mb-3">
        <div class="col-md-6">
            <div class="p-3 border rounded h-100">
                <div><strong>Phương thức thanh toán:</strong> ${order.paymentMethod}</div>
                <div><strong>Trạng thái đơn:</strong> ${order.orderStatus}</div>
            </div>
        </div>
        <div class="col-md-6">
            <div class="p-3 border rounded h-100">
                <div><strong>Ngày tạo:</strong> ${order.createdAt}</div>
            </div>
        </div>
    </div>

    <!-- Items of this shop -->
    <div class="table-responsive">
        <table class="table table-hover align-middle">
            <thead>
            <tr>
                <th>#</th>
                <th>Sản phẩm</th>
                <th class="text-end">Số lượng</th>
                <th class="text-end">Đơn giá</th>
                <th class="text-end">Thành tiền</th>
                <th>Trạng thái</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="it" items="${shopItems}" varStatus="st">
                <tr>
                    <td>${st.index + 1}</td>
                    <td><c:out value='${it.product != null ? it.product.name : "Sản phẩm"}'/></td>
                    <td class="text-end">${it.quantity}</td>
                    <td class="text-end"><fmt:formatNumber value='${it.unitPrice}' type='currency'/></td>
                    <td class="text-end"><fmt:formatNumber value='${it.totalPrice}' type='currency'/></td>
                    <td>${it.status}</td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>

    <div class="d-flex justify-content-end">
        <div class="p-3 border rounded" style="min-width: 320px;">
            <div class="d-flex justify-content-between">
                <span><strong>Tổng tiền hàng (shop):</strong></span>
                <span><fmt:formatNumber value='${shopTotal}' type='currency'/></span>
            </div>
        </div>
    </div>
</div>
