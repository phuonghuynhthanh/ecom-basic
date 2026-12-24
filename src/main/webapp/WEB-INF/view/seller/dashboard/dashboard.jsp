<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

        <!-- Set page variables for master layout -->
        <c:set var="pageTitle" value="Tổng quan" scope="request" />
        <c:set var="pageDescription" value="Tổng quan cửa hàng của bạn" scope="request" />
        <c:set var="contentPage" value="../dashboard/dashboard-content.jsp" scope="request" />

        <!-- Add dashboard specific CSS -->
        <c:set var="additionalCSS">
            <c:url value='/resources/seller/css/seller-dashboard.css' />
        </c:set>
        <c:set var="additionalCSS" value="${additionalCSS}" scope="request" />

        <!-- Include master layout -->
        <jsp:include page="../layout/master.jsp" />