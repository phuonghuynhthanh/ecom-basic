<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
            <fmt:setLocale value="vi_VN" />

            <!DOCTYPE html>
            <html lang="vi">

            <head>
                <meta charset="UTF-8">
                <title>Giỏ hàng</title>
                <script src="https://cdn.tailwindcss.com"></script>
                <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&display=swap"
                    rel="stylesheet">
                <style>
                    body {
                        font-family: 'Inter', sans-serif;
                    }
                </style>
            </head>

            <body class="bg-[#f5f5f5]">
                <div class="max-w-6xl mx-auto py-6">

                    <!-- Header -->
                    <div class="grid grid-cols-12 bg-white rounded-t-lg border px-4 py-3 text-sm text-gray-600">
                        <div class="col-span-6">Sản Phẩm</div>
                        <div class="col-span-2 text-center">Đơn Giá</div>
                        <div class="col-span-2 text-center">Số Lượng</div>
                        <div class="col-span-1 text-center">Số Tiền</div>
                        <div class="col-span-1 text-center">Thao Tác</div>
                    </div>

                    <!-- Shop groups -->
                    <c:forEach var="group" items="${shopGroups}">
                        <div class="bg-white border-x border-b rounded-b-lg mb-4">

                            <!-- Shop header -->
                            <div class="flex items-center gap-2 px-4 py-3 border-b">
                                <input type="checkbox" class="shpck mr-2" />
                                <span class="text-[#ee4d2d] font-semibold">${group.shop.displayName}</span>
                            </div>

                            <!-- Optional promo banner -->
                            <div class="px-4 py-3 bg-[#fff6f5] text-sm text-[#ee4d2d] border-b">
                                <span class="inline-block bg-[#ffede8] text-[#ee4d2d] px-2 py-[2px] rounded mr-2">Combo
                                    khuyến mãi</span>
                                Mua thêm để được giảm thêm!
                            </div>

                            <!-- Product items -->
                            <c:forEach var="cd" items="${group.items}">
                                <c:set var="disabled" value="${cd.product.status ne 'ACTIVE' or cd.product.deleted}" />

                                <div class="grid grid-cols-12 items-center px-4 py-4 border-b text-sm
                            ${disabled ? 'opacity-50 select-none' : ''}" data-unit="${cd.price}"
                                    data-qty="${cd.quantity}">

                                    <!-- Thông tin sản phẩm -->
                                    <div class="col-span-6 flex items-center gap-3">
                                        <input type="checkbox" class="rowck mr-2" name="ids" value="${cd.id}"
                                            form="checkoutForm" ${disabled ? "disabled" : "checked" } />

                                        <img src="${cd.product.imageUrl}"
                                            class="w-16 h-16 object-cover rounded border" />
                                        <div class="min-w-0">
                                            <div class="font-medium truncate max-w-[420px]">${cd.product.name}</div>

                                            <!-- Đổi phân loại (dropdown mở ra khi bấm nút) -->
                                            <c:if test="${not empty variantsMap[cd.product.id] && !disabled}">
                                                <div class="mt-1">
                                                    <button type="button"
                                                        class="text-sm text-[#ee4d2d] underline hover:opacity-80"
                                                        data-toggle-variant="${cd.id}">
                                                        <c:choose>
                                                            <c:when test="${cd.variant != null}">Đổi phân loại</c:when>
                                                            <c:otherwise>Chọn phân loại</c:otherwise>
                                                        </c:choose>
                                                    </button>

                                                    <!-- Panel chọn variant -->
                                                    <div class="mt-2 hidden" id="variant-panel-${cd.id}">
                                                        <form method="post"
                                                            action="${pageContext.request.contextPath}/cart/change-variant"
                                                            class="flex items-center gap-2">
                                                            <input type="hidden" name="cartDetailId" value="${cd.id}" />

                                                            <select name="variantId"
                                                                class="border rounded px-2 py-1 text-sm"
                                                                onchange="this.form.submit()">
                                                                <option value="" ${cd.variant==null ? 'selected' : '' }>
                                                                    Không chọn</option>
                                                                <c:forEach var="v"
                                                                    items="${variantsMap[cd.product.id]}">
                                                                    <option value="${v.id}" ${cd.variant !=null &&
                                                                        cd.variant.id==v.id ? 'selected' : '' }>
                                                                        ${v.name}
                                                                        <c:if test="${v.price != null}">
                                                                            -
                                                                            <fmt:formatNumber value="${v.price}"
                                                                                type="currency" />
                                                                        </c:if>
                                                                    </option>
                                                                </c:forEach>
                                                            </select>

                                                            <c:if test="${not empty _csrf}">
                                                                <input type="hidden" name="${_csrf.parameterName}"
                                                                    value="${_csrf.token}" />
                                                            </c:if>
                                                        </form>
                                                    </div>
                                                </div>
                                            </c:if>

                                            <!-- Hiển thị phân loại hiện tại -->
                                            <c:if test="${cd.variant != null}">
                                                <div class="text-gray-500 text-sm">Phân loại hiện tại:
                                                    ${cd.variant.name}</div>
                                            </c:if>

                                            <!-- Ngưng bán -->
                                            <c:if test="${disabled}">
                                                <div class="text-red-500 text-xs mt-1">Sản phẩm đã ngưng bán</div>
                                            </c:if>
                                        </div>
                                    </div>

                                    <!-- Đơn giá -->
                                    <div class="col-span-2 text-center">
                                        <span class="text-[#ee4d2d] font-semibold">
                                            <fmt:formatNumber value="${cd.price}" type="currency" />
                                        </span>
                                    </div>

                                    <!-- Số lượng -->
                                    <div class="col-span-2">
                                        <c:if test="${disabled}">
                                            <span class="text-gray-400">${cd.quantity}</span>
                                        </c:if>
                                        <c:if test="${!disabled}">
                                            <form method="post" action="${pageContext.request.contextPath}/cart/update"
                                                class="flex justify-center items-center gap-2 qty-form">
                                                <input type="hidden" name="cartDetailId" value="${cd.id}" />
                                                <button type="button" class="w-8 h-8 border rounded btn-dec">−</button>
                                                <input type="number" name="qty" value="${cd.quantity}" min="1"
                                                    class="w-14 border rounded text-center qty-input" />
                                                <button type="button" class="w-8 h-8 border rounded btn-inc">+</button>
                                                <c:if test="${not empty _csrf}">
                                                    <input type="hidden" name="${_csrf.parameterName}"
                                                        value="${_csrf.token}" />
                                                </c:if>
                                            </form>
                                        </c:if>
                                    </div>

                                    <!-- Tổng tiền dòng -->
                                    <div class="col-span-1 text-center font-semibold text-[#ee4d2d] line-total">
                                        <fmt:formatNumber value="${cd.price * cd.quantity}" type="currency" />
                                    </div>

                                    <!-- Xoá -->
                                    <div class="col-span-1 text-center">
                                        <c:if test="${!disabled}">
                                            <form method="post"
                                                action="${pageContext.request.contextPath}/delete-cart-product">
                                                <input type="hidden" name="cartDetailId" value="${cd.id}" />
                                                <button class="text-[#ee4d2d] hover:underline">Xóa</button>
                                                <c:if test="${not empty _csrf}">
                                                    <input type="hidden" name="${_csrf.parameterName}"
                                                        value="${_csrf.token}" />
                                                </c:if>
                                            </form>
                                        </c:if>
                                    </div>
                                </div>
                            </c:forEach>

                            <!-- Tổng từng shop -->
                            <div class="flex justify-end items-center gap-2 px-4 py-3 border-t">
                                <span class="text-sm">Tạm tính shop:</span>
                                <span class="text-lg font-semibold text-[#ee4d2d] shop-total"
                                    data-total="${group.shopTotal}">
                                    <fmt:formatNumber value="${group.shopTotal}" type="currency" />
                                </span>
                            </div>
                        </div>
                    </c:forEach>

                    <!-- Footer checkout -->
                    <div class="bg-white border rounded-lg px-4 py-3 flex items-center justify-between">
                        <div class="flex items-center gap-4 text-sm">
                            <label class="inline-flex items-center gap-2">
                                <input id="ck-all" type="checkbox" checked />
                                Chọn Tất Cả
                            </label>
                        </div>

                        <form id="checkoutForm" method="post" action="${pageContext.request.contextPath}/cart/checkout"
                            class="flex items-center gap-4">
                            <div class="text-sm text-gray-600">
                                Tổng cộng (<span id="sel-count">0</span> Sản phẩm):
                                <span class="text-xl font-bold text-[#ee4d2d]" id="grand-total">
                                    <fmt:formatNumber value="${grandTotal}" type="currency" />
                                </span>
                            </div>

                            <c:if test="${not empty _csrf}">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                            </c:if>

                            <button type="submit" class="bg-[#ee4d2d] text-white px-6 py-2 rounded">
                                Mua Hàng
                            </button>
                        </form>
                    </div>
                </div>

                <!-- JS tăng/giảm số lượng -->
                <script>
                    document.addEventListener("DOMContentLoaded", () => {
                        document.querySelectorAll('.qty-form').forEach(form => {
                            const dec = form.querySelector('.btn-dec');
                            const inc = form.querySelector('.btn-inc');
                            const input = form.querySelector('.qty-input');
                            const submitWith = (val) => {
                                input.value = Math.max(1, parseInt(val || '1', 10));
                                form.submit();
                            };
                            dec?.addEventListener('click', e => { e.preventDefault(); submitWith(parseInt(input.value || '1', 10) - 1); });
                            inc?.addEventListener('click', e => { e.preventDefault(); submitWith(parseInt(input.value || '1', 10) + 1); });
                        });

                        // Tính tổng
                        const rowCks = [...document.querySelectorAll('.rowck')];
                        const grandEl = document.getElementById('grand-total');
                        const selCount = document.getElementById('sel-count');
                        const ckAll = document.getElementById('ck-all');

                        function recalc() {
                            let total = 0, count = 0;
                            document.querySelectorAll('[data-unit][data-qty]').forEach(row => {
                                const ck = row.querySelector('.rowck');
                                if (ck && ck.checked && !ck.disabled) {
                                    const unit = Number(row.dataset.unit) || 0;
                                    const qty = Number(row.dataset.qty) || 0;
                                    total += unit * qty;
                                    count += qty;
                                }
                            });
                            grandEl.textContent = new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(total);
                            selCount.textContent = count;
                        }

                        rowCks.forEach(ck => ck.addEventListener('change', recalc));
                        ckAll?.addEventListener('change', e => {
                            const on = e.target.checked;
                            rowCks.forEach(ck => { if (!ck.disabled) ck.checked = on; });
                            recalc();
                        });

                        document.getElementById('checkoutForm')?.addEventListener('submit', e => {
                            const picked = rowCks.some(ck => ck.checked && !ck.disabled);
                            if (!picked) {
                                e.preventDefault();
                                alert('Vui lòng chọn ít nhất 1 sản phẩm để tiếp tục.');
                            }
                        });

                        // Toggle phân loại
                        document.querySelectorAll('[data-toggle-variant]').forEach(btn => {
                            btn.addEventListener('click', () => {
                                const id = btn.getAttribute('data-toggle-variant');
                                const panel = document.getElementById('variant-panel-' + id);
                                if (!panel) return;
                                document.querySelectorAll('[id^="variant-panel-"]').forEach(p => {
                                    if (p !== panel) p.classList.add('hidden');
                                });
                                panel.classList.toggle('hidden');
                            });
                        });

                        recalc();
                    });
                </script>
            </body>

            </html>