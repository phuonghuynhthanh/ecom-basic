<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<fmt:setLocale value="vi_VN"/>

<div class="container py-4">
    <h3>Thanh toán</h3>

    <form method="post" action="${pageContext.request.contextPath}/order/place">
        <div class="row">
            <div class="col-md-8">
                <div class="card mb-3">
                    <div class="card-header"><strong>Địa chỉ nhận hàng</strong></div>
                    <div class="card-body">
                        <div class="row g-2">
                            <div class="col-md-6"><input class="form-control" name="receiverName"  placeholder="Họ tên" required/></div>
                            <div class="col-md-6"><input class="form-control" name="receiverPhone" placeholder="Số điện thoại" required/></div>
                            <div class="col-12 mt-2"><input class="form-control" name="receiverAddress" placeholder="Địa chỉ" required/></div>
                            <div class="col-md-4 mt-2"><input class="form-control" name="receiverProvince" placeholder="Tỉnh/TP" required/></div>
                            <div class="col-md-4 mt-2"><input class="form-control" name="receiverDistrict" placeholder="Quận/Huyện" required/></div>
                            <div class="col-md-4 mt-2"><input class="form-control" name="receiverWard"     placeholder="Phường/Xã" required/></div>
                        </div>
                    </div>
                </div>

                <c:set var="itemsTotal" value="0" scope="page"/>
                <c:set var="shipTotal"  value="0" scope="page"/>

                <c:forEach var="g" items="${groups}">
                    <div class="card mb-3">
                        <div class="card-header"><strong>${g.shop.displayName}</strong></div>
                        <div class="card-body">
                            <table class="table table-sm align-middle">
                                <thead><tr><th>Sản phẩm</th><th>Đơn giá</th><th>SL</th><th>Tạm tính</th></tr></thead>
                                <tbody>
                                <c:set var="shopQty" value="0"/>
                                <c:forEach var="cd" items="${g.items}">
                                    <tr>
                                        <td>${cd.product.name}
                                            <c:if test="${cd.variant != null}"> - ${cd.variant.name}</c:if>
                                        </td>
                                        <td><fmt:formatNumber value="${cd.price}" type="currency"/></td>
                                        <td>${cd.quantity}</td>
                                        <td><fmt:formatNumber value="${cd.price * cd.quantity}" type="currency"/></td>
                                    </tr>
                                    <c:set var="itemsTotal" value="${itemsTotal + (cd.price * cd.quantity)}"/>
                                    <c:set var="shopQty"   value="${shopQty + cd.quantity}"/>
                                </c:forEach>
                                </tbody>
                            </table>

                            <%
                                // tính ship shop ngay trên JSP (demo): 30k + 5k*(qty-1)
                                // Lưu ý: server vẫn sẽ tính lại khi placeOrder
                            %>
                            <c:set var="shopShip" value="${30000 + (shopQty > 0 ? (shopQty-1)*5000 : 0)}"/>
                            <div class="d-flex justify-content-between">
                                <span>Phí vận chuyển (shop):</span>
                                <strong><fmt:formatNumber value="${shopShip}" type="currency"/></strong>
                            </div>
                            <c:set var="shipTotal" value="${shipTotal + shopShip}"/>
                        </div>
                    </div>
                </c:forEach>

                <div class="card">
                    <div class="card-header"><strong>Phương thức thanh toán</strong></div>
                    <div class="card-body">
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="paymentMethod" id="pmCOD" value="COD" checked>
                            <label class="form-check-label" for="pmCOD">Thanh toán khi nhận hàng (COD)</label>
                        </div>
                        <div class="form-check mt-2">
                            <input class="form-check-input" type="radio" name="paymentMethod" id="pmVNPAY" value="VNPAY">
                            <label class="form-check-label" for="pmVNPAY">Thanh toán VNPay</label>
                        </div>
                    </div>
                </div>

                <div class="mt-3">
                    <button class="btn btn-primary btn-lg">Đặt hàng</button>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card">
                    <div class="card-header"><strong>Tóm tắt đơn hàng</strong></div>
                    <div class="card-body">
                        <div class="d-flex justify-content-between">
                            <span>Tổng tiền hàng</span>
                            <strong><fmt:formatNumber value="${itemsTotal}" type="currency"/></strong>
                        </div>
                        <div class="d-flex justify-content-between">
                            <span>Tổng phí vận chuyển</span>
                            <strong><fmt:formatNumber value="${shipTotal}" type="currency"/></strong>
                        </div>
                        <hr/>
                        <div class="d-flex justify-content-between">
                            <span>Thành tiền</span>
                            <h5 class="mb-0 text-danger">
                                <fmt:formatNumber value="${itemsTotal + shipTotal}" type="currency"/>
                            </h5>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <c:if test="${not empty _csrf}">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
        </c:if>
    </form>
</div>
