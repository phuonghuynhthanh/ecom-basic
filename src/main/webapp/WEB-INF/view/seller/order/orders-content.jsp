<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="seller-card">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h5 class="card-title mb-0">Đơn hàng của shop</h5>
    </div>

    <div class="table-responsive">
        <table class="table table-hover align-middle">
            <thead>
            <tr>
                <th scope="col">STT</th>
                <th scope="col">Khách hàng</th>
                <th scope="col">Ngày tạo</th>
                <th scope="col">Trạng thái</th>
                <th scope="col" class="text-end">Thao tác</th>
            </tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${empty orders}">
                    <tr>
                        <td colspan="5" class="text-center py-4">
                            <div class="empty-state">
                                <img src="<c:url value='/resources/seller/images/empty-orders.svg'/>" alt="No orders"
                                     style="width: 120px; height: 120px;">
                                <p class="text-muted mt-2">Chưa có đơn hàng nào</p>
                            </div>
                        </td>
                    </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="o" items="${orders}" varStatus="st">
                        <tr>
                            <td>
                                <c:set var="stt" value="${st.index + 1 + (currentPage * pageSize)}"/>
                                ${stt}
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${not empty o.user}">${o.user.fullName}</c:when>
                                    <c:otherwise>Khách hàng</c:otherwise>
                                </c:choose>
                            </td>
                            <td>${o.createdAt}</td>
                            <td>${o.orderStatus}</td>
                            <td class="text-end">
                                <a href="<c:url value='/seller/orders/${o.id}'/>" class="btn btn-sm btn-primary">
                                    <i class="fas fa-eye"></i> Xem
                                </a>
                            </td>
                        </tr>
                    </c:forEach>

                    <!-- Pagination -->
                    <tr>
                        <td colspan="5">
                            <nav aria-label="Orders pagination" class="mt-3">
                                <ul class="pagination justify-content-center mb-0">
                                    <li class="page-item ${currentPage == 0 ? 'disabled' : ''}">
                                        <a class="page-link" href="?page=${currentPage - 1}&size=${pageSize}">Trước</a>
                                    </li>
                                    <c:forEach var="i" begin="0" end="${totalPages - 1}">
                                        <li class="page-item ${i == currentPage ? 'active' : ''}">
                                            <a class="page-link" href="?page=${i}&size=${pageSize}">${i + 1}</a>
                                        </li>
                                    </c:forEach>
                                    <li class="page-item ${currentPage + 1 >= totalPages ? 'disabled' : ''}">
                                        <a class="page-link" href="?page=${currentPage + 1}&size=${pageSize}">Sau</a>
                                    </li>
                                </ul>
                            </nav>
                        </td>
                    </tr>
                </c:otherwise>
            </c:choose>
            </tbody>
        </table>
    </div>
</div>
