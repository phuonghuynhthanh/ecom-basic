<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sản phẩm - ShopSWP</title>
</head>
<body>
<jsp:include page="../layout/header.jsp"/>
<main class="wide browse">
    <%-- Bộ lọc, sắp xếp và số trang cùng thuộc một biểu mẫu GET nên không làm mất lựa chọn của nhau. --%>
    <form id="filter" action="<c:url value='/products'/>" class="sieve">
        <details open>
            <summary>Bộ lọc</summary>
        <input type="hidden" name="q" value="${fn:escapeXml(q)}">
        <fieldset>
            <legend>Danh mục</legend>
            <c:forEach var="cat" items="${categories}">
                <label><input type="checkbox" name="category" value="${cat.id}" ${not empty selectedCategories && selectedCategories.contains(cat.id) ? 'checked' : ''}> <c:out value="${cat.name}"/></label>
            </c:forEach>
        </fieldset>
        <fieldset>
            <legend>Khoảng giá (đồng)</legend>
            <div class="range">
                <input type="number" min="0" step="1000" name="minPrice" value="<c:if test='${not empty minPrice}'>${fn:replace(minPrice.longValue(), ',', '')}</c:if>" placeholder="Từ" aria-label="Giá từ">
                <input type="number" min="0" step="1000" name="maxPrice" value="<c:if test='${not empty maxPrice}'>${fn:replace(maxPrice.longValue(), ',', '')}</c:if>" placeholder="Đến" aria-label="Giá đến">
            </div>
        </fieldset>
        <fieldset>
            <legend>Đánh giá</legend>
            <label><input type="radio" name="rating" value="" ${empty rating ? 'checked' : ''}> Bất kỳ</label>
            <label><input type="radio" name="rating" value="5" ${rating == 5 ? 'checked' : ''}> 5 sao</label>
            <label><input type="radio" name="rating" value="4" ${rating == 4 ? 'checked' : ''}> Từ 4 sao</label>
            <label><input type="radio" name="rating" value="3" ${rating == 3 ? 'checked' : ''}> Từ 3 sao</label>
        </fieldset>
        <button class="btn btn-primary">Áp dụng</button>
        <a href="<c:url value='/products'/>"><i class="fas fa-filter-circle-xmark" aria-hidden="true"></i> Xóa lọc</a>
        </details>
    </form>
    <script>if (innerWidth < 992) document.querySelector('.sieve details').open = false</script>

    <section>
        <div class="home-title">
            <div>
                <h1><c:choose><c:when test="${not empty q}">Kết quả cho “<c:out value="${q}"/>”</c:when><c:otherwise>Tất cả sản phẩm</c:otherwise></c:choose></h1>
                <p>${totalProducts} sản phẩm</p>
            </div>
            <label class="sorter">Sắp xếp
                <select name="sort" form="filter" onchange="this.form.requestSubmit()">
                    <option value="">Mặc định</option>
                    <option value="moi-nhat" ${sort == 'moi-nhat' ? 'selected' : ''}>Mới nhất</option>
                    <option value="gia-tang-dan" ${sort == 'gia-tang-dan' ? 'selected' : ''}>Giá tăng dần</option>
                    <option value="gia-giam-dan" ${sort == 'gia-giam-dan' ? 'selected' : ''}>Giá giảm dần</option>
                </select>
            </label>
        </div>
        <h2 class="visually-hidden">Danh sách</h2>
        <c:choose>
            <c:when test="${not empty products}">
                <div class="items">
                    <c:forEach items="${products}" var="product">
                        <c:set var="p" value="${product}" scope="request"/>
                        <jsp:include page="card.jsp"/>
                    </c:forEach>
                </div>
                <c:if test="${totalPages > 1}">
                    <nav class="pages" aria-label="Trang">
                        <c:forEach var="i" begin="1" end="${totalPages}">
                            <button form="filter" name="page" value="${i}" aria-label="Trang ${i}" ${i == currentPage ? 'aria-current="page"' : ''}>${i}</button>
                        </c:forEach>
                    </nav>
                </c:if>
            </c:when>
            <c:otherwise>
                <div class="nothing">
                    <h2>Không tìm thấy sản phẩm</h2>
                    <p>Hãy bỏ bớt điều kiện hoặc thử từ khóa khác.</p>
                    <a class="btn btn-outline-danger" href="<c:url value='/products'/>"><i class="fas fa-filter-circle-xmark" aria-hidden="true"></i> Xóa lọc</a>
                </div>
            </c:otherwise>
        </c:choose>
    </section>
</main>
<jsp:include page="../layout/footer.jsp"/>
</body>
</html>
