<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<h2>Sửa sản phẩm: [${p.id}] ${p.name}</h2>

<c:if test="${param.updated != null}">
    <p style="color:green;">Đã cập nhật: ${param.updated}</p>
</c:if>
<c:if test="${param.deleted != null}">
    <p style="color:green;">Đã xoá: ${param.deleted}</p>
</c:if>

<!-- ====== FORM 1: THÔNG TIN CƠ BẢN ====== -->
<h3>Thông tin cơ bản & Gallery</h3>
<form method="post" enctype="multipart/form-data"
      action="${pageContext.request.contextPath}/seller/products/${p.id}/update-basic">
    <c:if test="${_csrf != null}">
        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
    </c:if>

    <p>
        <label>Tên:</label><br/>
        <input type="text" name="name" value="${p.name}" required/>
    </p>

    <p>
        <label>Mô tả:</label><br/>
        <textarea name="description" rows="4" cols="60">${p.description}</textarea>
    </p>

    <p>
        <label>Danh mục:</label><br/>
        <c:forEach items="${categories}" var="cat">
            <label style="margin-right:12px;">
                <input type="checkbox" name="categoryIds" value="${cat.id}"
                       <c:if test="${p.categories.contains(cat)}">checked</c:if> />
                    ${cat.name}
            </label>
        </c:forEach>
    </p>

    <p>
        <label>
            <input type="checkbox" name="hasVariants" value="true" <c:if test="${p.hasVariants}">checked</c:if> />
            Sản phẩm có biến thể
        </label>
    </p>

    <c:choose>
        <c:when test="${!p.hasVariants}">
            <p>
                <label>Giá (khi KHÔNG có biến thể):</label><br/>
                <input type="number" step="0.01" name="price" value="${p.price}"/>
            </p>
        </c:when>
        <c:otherwise>
            <p>
                <label>Giá cơ bản (fallback cho biến thể không có giá):</label><br/>
                <input type="number" step="0.01" name="basePrice" value="${p.price}"/>
            </p>
        </c:otherwise>
    </c:choose>

    <p><b>Ảnh đại diện hiện tại:</b> ${p.imageUrl}</p>

    <p><b>Gallery hiện tại:</b></p>
    <c:if test="${empty p.imageUrls}">
        <p>(Chưa có ảnh)</p>
    </c:if>
    <c:if test="${not empty p.imageUrls}">
        <table border="1" cellpadding="6" cellspacing="0">
            <tr><th>Ảnh</th><th>Đặt làm đại diện</th><th>Xóa?</th></tr>
            <c:forEach items="${p.imageUrls}" var="img">
                <tr>
                    <td>
                            ${img}<br/>
                        <img src="${pageContext.request.contextPath}/resources/images/${img}" width="120"/>
                    </td>
                    <td style="text-align:center;">
                        <input type="radio" name="coverImage" value="${img}"
                               <c:if test="${img == p.imageUrl}">checked</c:if> />
                    </td>
                    <td style="text-align:center;">
                        <input type="checkbox" name="removeImageUrl" value="${img}"/>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </c:if>

    <p>
        Thêm ảnh mới vào gallery: <input type="file" name="addImages" multiple accept="image/*"/>
        <br/><small>Lưu tại /resources/images/products/${p.shop.id}/</small>
    </p>

    <p>
        Hoặc tải **ảnh đại diện mới**:
        <input type="file" name="coverUpload" accept="image/*"/>
        <br/><small>Nếu chọn ảnh mới ở đây, hệ thống sẽ đặt ảnh này làm đại diện và thêm vào gallery.</small>
    </p>

    <p><button type="submit">Lưu thông tin cơ bản</button></p>
</form>


<!-- ========== FORM 2: CẬP NHẬT GIÁ & ẢNH BIẾN THỂ (1 form duy nhất) ========== -->
<c:if test="${p.hasVariants}">
    <h3>Biến thể</h3>
    <form method="post" enctype="multipart/form-data"
          action="${pageContext.request.contextPath}/seller/products/${p.id}/update-variants">
        <c:if test="${_csrf != null}">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
        </c:if>

        <p>Khoảng giá hiện tại: ${p.priceMin} - ${p.priceMax}</p>

        <table border="1" cellpadding="6" cellspacing="0">
            <tr>
                <th>Tổ hợp</th>
                <th>Giá</th>
                <th>Ảnh hiện tại</th>
                <th>Chọn ảnh từ gallery</th>
                <th>Upload ảnh mới</th>
                <th>Xóa ảnh?</th>
                <th>Xóa biến thể?</th>
            </tr>

            <c:forEach items="${variants}" var="v" varStatus="st">
                <tr>
                    <td>${variantDisplay[v.id]}</td>

                    <!-- GIÁ -->
                    <td>
                        <input type="hidden" name="variantId" value="${v.id}"/>
                        <input type="number" step="0.01" name="variantPrice"
                               value="<c:out value='${v.price}'/>"
                               placeholder="để trống = dùng giá cơ bản"/>
                    </td>

                    <!-- ẢNH HIỆN TẠI -->
                    <td>
                        <c:choose>
                            <c:when test="${not empty v.imageUrl}">
                                ${v.imageUrl}<br/>
                                <img src="${pageContext.request.contextPath}/resources/images/${v.imageUrl}" width="100"/>
                            </c:when>
                            <c:otherwise>(không có)</c:otherwise>
                        </c:choose>
                    </td>

                    <!-- CHỌN TỪ GALLERY -->
                    <td>
                        <select name="variantImageFromGallery">
                            <option value="">-- không đổi --</option>
                            <c:forEach items="${p.imageUrls}" var="img">
                                <option value="${img}">${img}</option>
                            </c:forEach>
                        </select>
                    </td>

                    <!-- UPLOAD MỚI -->
                    <td><input type="file" name="variantImage" accept="image/*"/></td>

                    <!-- XÓA ẢNH -->
                    <td style="text-align:center;">
                        <input type="checkbox" name="clearVariantImage" value="${v.id}"/>
                    </td>

                    <!-- XÓA BIẾN THỂ -->
                    <td style="text-align:center;">
                        <input type="checkbox" name="deleteVariant" value="${v.id}"/>
                    </td>
                </tr>
            </c:forEach>
        </table>

        <p style="margin-top:10px;">
            <button type="submit">Lưu giá/ảnh & xóa biến thể đã chọn</button>
        </p>
    </form>
</c:if>
