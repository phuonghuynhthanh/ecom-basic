<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!doctype html>
<html lang="vi">
<head>
    <meta charset="UTF-8"/>
    <title>Thanh toán thành công</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>
<body class="bg-light">
<div class="container py-5">
    <div class="card shadow-sm">
        <div class="card-body text-center">
            <h3 class="text-success mb-3">Thanh toán thành công</h3>
            <p>Đơn hàng của bạn đã được ghi nhận.</p>
            <p><b>Mã đơn:</b> <span class="text-primary">#${orderId}</span></p>
            <a class="btn btn-primary" href="<c:url value='/orders/${orderId}'/>">Xem chi tiết đơn</a>
            <a class="btn btn-outline-secondary ms-2" href="<c:url value='/'/>">Về trang chủ</a>
        </div>
    </div>
</div>
</body>
</html>
