<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<fmt:setLocale value="vi_VN"/>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thanh toán</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- CSRF (nếu bật Spring Security CSRF) -->
    <c:if test="${not empty _csrf}">
        <meta name="_csrf" content="${_csrf.token}"/>
        <meta name="_csrf_header" content="${_csrf.headerName}"/>
    </c:if>
</head>
<body>
<div class="container py-4">
    <h3>Thanh toán</h3>

    <form id="placeOrderForm" method="post" action="${pageContext.request.contextPath}/order/place">
        <div class="row">
            <div class="col-md-8">

                <!-- Địa chỉ nhận hàng -->
                <div class="card mb-3">
                    <div class="card-header"><strong>Địa chỉ nhận hàng</strong></div>
                    <div class="card-body">
                        <div class="row g-2">
                            <div class="col-md-6">
                                <input class="form-control" name="receiverName" placeholder="Họ tên" required/>
                            </div>
                            <div class="col-md-6">
                                <input class="form-control" name="receiverPhone" placeholder="Số điện thoại" required/>
                            </div>
                            <div class="col-12 mt-2">
                                <input class="form-control" name="receiverAddress" placeholder="Địa chỉ chi tiết (Số nhà, đường...)" required/>
                            </div>

                            <!-- Province -->
                            <div class="col-md-4 mt-2">
                                <label class="form-label">Tỉnh/Thành phố</label>
                                <select id="province" class="form-select" required>
                                    <option value="">-- Chọn Tỉnh/TP --</option>
                                </select>
                                <input type="hidden" name="receiverProvince" id="receiverProvince"/>
                            </div>
                            <!-- District -->
                            <div class="col-md-4 mt-2">
                                <label class="form-label">Quận/Huyện</label>
                                <select id="district" class="form-select" required disabled>
                                    <option value="">-- Chọn Quận/Huyện --</option>
                                </select>
                                <input type="hidden" name="receiverDistrict" id="receiverDistrict"/>
                            </div>
                            <!-- Ward -->
                            <div class="col-md-4 mt-2">
                                <label class="form-label">Phường/Xã</label>
                                <select id="ward" class="form-select" required disabled>
                                    <option value="">-- Chọn Phường/Xã --</option>
                                </select>
                                <input type="hidden" name="receiverWard" id="receiverWard"/>
                            </div>

                            <!-- GHN target -->
                            <input type="hidden" name="toDistrictId" id="toDistrictId"/>
                            <input type="hidden" name="toWardCode"   id="toWardCode"/>
                        </div>
                    </div>
                </div>

                <!-- Các shop & sản phẩm -->
                <c:set var="itemsTotal" value="0" scope="page"/>
                <div id="shopBlocks">
                    <c:forEach var="g" items="${groups}">
                        <div class="card mb-3" data-shop-id="${g.shop.id}">
                            <div class="card-header d-flex justify-content-between align-items-center">
                                <strong>${g.shop.displayName}</strong>
                                <small class="text-muted">Mã shop: ${g.shop.id}</small>
                            </div>
                            <div class="card-body">
                                <table class="table table-sm align-middle">
                                    <thead>
                                    <tr>
                                        <th style="width:55%">Sản phẩm</th>
                                        <th style="width:15%">Đơn giá</th>
                                        <th style="width:15%">SL</th>
                                        <th style="width:15%">Tạm tính</th>
                                    </tr>
                                    </thead>
                                    <tbody>
                                    <c:forEach var="cd" items="${g.items}">
                                        <tr>
                                            <td>
                                                    ${cd.product.name}
                                                <c:if test="${cd.variant != null}">
                                                    <span class="text-muted"> - ${cd.variant.name}</span>
                                                </c:if>
                                            </td>
                                            <td><fmt:formatNumber value="${cd.price}" type="currency"/></td>
                                            <td>${cd.quantity}</td>
                                            <td><fmt:formatNumber value="${cd.price * cd.quantity}" type="currency"/></td>
                                        </tr>
                                        <c:set var="itemsTotal" value="${itemsTotal + (cd.price * cd.quantity)}"/>
                                    </c:forEach>
                                    </tbody>
                                </table>

<%--                                <div class="d-flex justify-content-between mt-2">--%>
<%--                                    <span>Phí vận chuyển (shop):</span>--%>
<%--                                    <strong class="text-danger shop-fee" data-shop-id="${g.shop.id}">0 ₫</strong>--%>
<%--                                </div>--%>
                            </div>
                        </div>
                    </c:forEach>
                </div>

                <!-- Phương thức thanh toán -->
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
                    <button id="btnPlaceOrder" class="btn btn-primary btn-lg">Đặt hàng</button>
                </div>
            </div>

            <!-- Tóm tắt -->
            <div class="col-md-4">
                <div class="card" id="summaryCard">
                    <div class="card-header"><strong>Tóm tắt đơn hàng</strong></div>
                    <div class="card-body">
                        <div class="d-flex justify-content-between">
                            <span>Tổng tiền hàng</span>
                            <strong id="itemsTotalText"><fmt:formatNumber value="${itemsTotal}" type="currency"/></strong>
                        </div>
                        <!-- số thô để JS tính toán chính xác -->
                        <input type="hidden" id="itemsTotalValue" value="${itemsTotal}"/>

                        <div class="d-flex justify-content-between">
                            <span>Tổng phí vận chuyển</span>
                            <strong id="shipTotalText">0 ₫</strong>
                        </div>
                        <hr/>
                        <div class="d-flex justify-content-between">
                            <span>Thành tiền</span>
                            <h5 class="mb-0 text-danger" id="grandTotalText">
                                <fmt:formatNumber value="${itemsTotal}" type="currency"/>
                            </h5>
                        </div>
                        <input type="hidden" name="clientShipTotal" id="clientShipTotal" value="0"/>
                    </div>
                </div>
            </div>
        </div>

        <c:if test="${not empty _csrf}">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
        </c:if>
    </form>
</div>

<script>
    // ===== CartDetail IDs (chắc chắn không có dấu phẩy thừa) =====
    const cartDetailIds = [];
    <c:forEach var="g" items="${groups}">
    <c:forEach var="cd" items="${g.items}">
    cartDetailIds.push(${cd.id});
    </c:forEach>
    </c:forEach>

    const vnd = new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' });
    // Lấy tổng tiền hàng dạng số thô (server render)
    const itemsTotal = Number(document.getElementById('itemsTotalValue')?.value || 0);

    // CSRF header (nếu bật)
    const csrfToken  = document.querySelector('meta[name="_csrf"]')?.getAttribute('content');
    const csrfHeader = document.querySelector('meta[name="_csrf_header"]')?.getAttribute('content') || 'X-CSRF-TOKEN';

    // ===== GHN địa giới =====
    async function loadProvinces() {
        try {
            const res = await fetch('${pageContext.request.contextPath}/shipping/ghn/provinces');
            if (!res.ok) throw new Error('HTTP ' + res.status);
            const data = await res.json();

            const sel = document.getElementById('province');
            sel.innerHTML = ''; // clear
            const opt0 = document.createElement('option');
            opt0.value = '';
            opt0.textContent = '-- Chọn Tỉnh/TP --';
            sel.appendChild(opt0);

            if (Array.isArray(data)) {
                data.forEach(p => {
                    const opt = document.createElement('option');
                    opt.value = p.ProvinceID;
                    opt.textContent = p.ProvinceName ?? String(p.ProvinceID);
                    opt.dataset.name = p.ProvinceName ?? '';
                    sel.appendChild(opt);
                });
            }
        } catch (e) {
            console.error('loadProvinces error:', e);
            alert('Không tải được danh sách Tỉnh/TP');
        }
    }

    async function loadDistricts(provinceId) {
        try {
            const res = await fetch('${pageContext.request.contextPath}/shipping/ghn/districts?provinceId=' + provinceId);
            if (!res.ok) throw new Error('HTTP ' + res.status);
            const data = await res.json();

            const sel = document.getElementById('district');
            sel.disabled = false;
            sel.innerHTML = '';
            const opt0 = document.createElement('option');
            opt0.value = '';
            opt0.textContent = '-- Chọn Quận/Huyện --';
            sel.appendChild(opt0);

            if (Array.isArray(data)) {
                data.forEach(d => {
                    const opt = document.createElement('option');
                    opt.value = d.DistrictID;
                    opt.textContent = d.DistrictName ?? String(d.DistrictID);
                    opt.dataset.name = d.DistrictName ?? '';
                    sel.appendChild(opt);
                });
            }

            const wardSel = document.getElementById('ward');
            wardSel.disabled = true;
            wardSel.innerHTML = '';
            const w0 = document.createElement('option');
            w0.value = '';
            w0.textContent = '-- Chọn Phường/Xã --';
            wardSel.appendChild(w0);
            document.getElementById('receiverWard').value = '';
            document.getElementById('toWardCode').value = '';
        } catch (e) {
            console.error('loadDistricts error:', e);
            alert('Không tải được Quận/Huyện');
        }
    }

    async function loadWards(districtId) {
        try {
            const res = await fetch('${pageContext.request.contextPath}/shipping/ghn/wards?districtId=' + districtId);
            if (!res.ok) throw new Error('HTTP ' + res.status);
            const data = await res.json();

            const sel = document.getElementById('ward');
            sel.disabled = false;
            sel.innerHTML = '';
            const w0 = document.createElement('option');
            w0.value = '';
            w0.textContent = '-- Chọn Phường/Xã --';
            sel.appendChild(w0);

            if (Array.isArray(data)) {
                data.forEach(w => {
                    const opt = document.createElement('option');
                    opt.value = w.WardCode;
                    opt.textContent = w.WardName ?? String(w.WardCode);
                    opt.dataset.name = w.WardName ?? '';
                    sel.appendChild(opt);
                });
            }
        } catch (e) {
            console.error('loadWards error:', e);
            alert('Không tải được Phường/Xã');
        }
    }

    // ===== Gọi tính phí GHN =====
    async function recalcShippingFee() {
        const toDistrictId = document.getElementById('district').value;
        const toWardCode   = document.getElementById('ward').value;
        if (!toDistrictId || !toWardCode || cartDetailIds.length === 0) {
            setShipTotals(0, []); return;
        }

        try {
            const headers = { 'Content-Type': 'application/json' };
            if (csrfToken) headers[csrfHeader] = csrfToken;

            const payload = {
                cartDetailIds,
                toDistrictId: parseInt(toDistrictId, 10),
                toWardCode
            };
            const res = await fetch('${pageContext.request.contextPath}/shipping/ghn/fee', {
                method: 'POST',
                headers,
                body: JSON.stringify(payload)
            });
            if (!res.ok) throw new Error('Fee API HTTP ' + res.status);
            const data = await res.json();
            setShipTotals(Number(data.totalFee || 0), data.shops || []);
        } catch (e) {
            console.error('recalcShippingFee error:', e);
            setShipTotals(0, []);
        }
    }

    // ===== Cập nhật tổng phí & grand total =====
    function setShipTotals(totalFee, shopFees) {
        document.getElementById('shipTotalText').textContent = vnd.format(totalFee);
        document.getElementById('clientShipTotal').value = totalFee;

        const grand = itemsTotal + (Number(totalFee) || 0);
        document.getElementById('grandTotalText').textContent = vnd.format(grand);

        document.querySelectorAll('.shop-fee').forEach(el => {
            const sid = Number(el.getAttribute('data-shop-id'));
            const found = Array.isArray(shopFees) ? shopFees.find(s => Number(s.shopId) === sid) : null;
            el.textContent = vnd.format(found ? (found.fee || 0) : 0);
        });
    }

    // ===== Events =====
    document.addEventListener('DOMContentLoaded', () => {
        loadProvinces();

        document.getElementById('province').addEventListener('change', e => {
            const opt  = e.target.selectedOptions[0];
            const name = opt ? (opt.dataset.name || '') : '';
            document.getElementById('receiverProvince').value = name;

            const pid = e.target.value;
            document.getElementById('receiverDistrict').value = '';
            document.getElementById('receiverWard').value = '';
            document.getElementById('toDistrictId').value = '';
            document.getElementById('toWardCode').value   = '';
            if (pid) loadDistricts(pid);
            setShipTotals(0, []);
        });

        document.getElementById('district').addEventListener('change', e => {
            const opt  = e.target.selectedOptions[0];
            const name = opt ? (opt.dataset.name || '') : '';
            document.getElementById('receiverDistrict').value = name;
            document.getElementById('toDistrictId').value = e.target.value;

            document.getElementById('receiverWard').value = '';
            document.getElementById('toWardCode').value   = '';
            const did = e.target.value;
            if (did) loadWards(did);
            setShipTotals(0, []);
        });

        document.getElementById('ward').addEventListener('change', e => {
            const opt  = e.target.selectedOptions[0];
            const name = opt ? (opt.dataset.name || '') : '';
            document.getElementById('receiverWard').value = name;
            document.getElementById('toWardCode').value   = e.target.value;
            recalcShippingFee();
        });

        // Chặn submit nếu chưa đủ địa chỉ GHN
        document.getElementById('placeOrderForm').addEventListener('submit', (ev) => {
            const toDistrictId = document.getElementById('toDistrictId').value;
            const toWardCode   = document.getElementById('toWardCode').value;
            if (!toDistrictId || !toWardCode) {
                ev.preventDefault();
                alert('Vui lòng chọn đủ Tỉnh/TP, Quận/Huyện, Phường/Xã để tính phí vận chuyển.');
            }
        });
    });
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
