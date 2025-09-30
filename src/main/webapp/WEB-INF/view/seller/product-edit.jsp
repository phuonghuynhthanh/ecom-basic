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
      action="${pageContext.request.contextPath}/seller/products/${p.id}">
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
            <input id="hasVariants" type="checkbox" name="hasVariants" value="true" <c:if test="${p.hasVariants}">checked</c:if> />
            Sản phẩm có biến thể
        </label>
    </p>

    <div id="noVariantBlock">
        <c:if test="${!p.hasVariants}">
            <p>
                <label>Giá (khi KHÔNG có biến thể):</label><br/>
                <input type="number" step="0.01" name="price" value="${p.price}"/>
            </p>
        </c:if>
    </div>

    <div id="basePriceBlock" style="display:none;">
        <c:if test="${p.hasVariants}">
            <p>
                <label>Giá cơ bản (fallback cho biến thể không có giá):</label><br/>
                <input type="number" step="0.01" name="price" value="${p.price}"/>
            </p>
        </c:if>
    </div>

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
                        <input type="radio" name="coverImage" value="${img}" <c:if test="${img == p.imageUrl}">checked</c:if> />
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
        Hoặc tải <b>ảnh đại diện mới</b>:
        <input type="file" name="coverUpload" accept="image/*"/>
        <br/><small>Nếu chọn ảnh ở đây, hệ thống đặt làm đại diện và thêm vào gallery.</small>
    </p>

    <p><button type="submit">Lưu thông tin cơ bản</button></p>
</form>

<!-- ========== FORM 2: BIẾN THỂ (đơn giản) ========== -->
<c:if test="${p.hasVariants}">
    <h3>Biến thể</h3>
    <form method="post" enctype="multipart/form-data"
          action="${pageContext.request.contextPath}/seller/products/${p.id}/variants">
        <c:if test="${_csrf != null}">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
        </c:if>

        <p>Khoảng giá hiện tại: ${p.priceMin} - ${p.priceMax}</p>

        <table border="1" cellpadding="6" cellspacing="0" width="100%">
            <thead>
            <tr>
                <th style="width:25%;">ID</th>
                <th style="width:35%;">Tên biến thể</th>
                <th style="width:15%;">Giá</th>
                <th style="width:25%;">Ảnh hiện tại</th>
                <th style="width:15%">Chọn ảnh từ gallery</th>
                <th style="width:15%">Upload ảnh mới</th>
                <th style="width:10%;">Xoá biến thể</th>
            </tr>
            </thead>
            <tbody id="variantTbody">
            <c:forEach items="${variants}" var="v" varStatus="st">
                <tr>
                    <td>
                            ${v.id}
                        <input type="hidden" name="variantId" value="${v.id}"/>
                    </td>
                    <td>
                        <input type="text" name="variantName" value="${v.name}" style="width:95%;" required/>
                    </td>
                    <td>
                        <input type="number" step="0.01" name="variantPrice"
                               value="<c:out value='${v.price}'/>"
                               placeholder="trống = dùng giá cơ bản" style="width:95%;"/>
                    </td>
                    <td>
                        <c:choose>
                            <c:when test="${not empty v.imageUrl}">
                                ${v.imageUrl}<br/>
                                <img src="${pageContext.request.contextPath}/resources/images/${v.imageUrl}" width="100"/>
                            </c:when>
                            <c:otherwise>(không có)</c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <select name="variantImageFromGallery">
                            <option value="">-- giữ nguyên --</option>
                            <c:forEach items="${p.imageUrls}" var="img">
                                <option value="${img}">${img}</option>
                            </c:forEach>
                        </select>
                    </td>
                    <td><input type="file" name="variantImage" accept="image/*"/></td>
                    <td style="text-align:center;">
                        <input type="checkbox" name="deleteVariant" value="${v.id}"/>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>

        <p style="margin-top:10px;">
            <button type="button" onclick="addVariantRow()">+ Thêm biến thể mới</button>
        </p>

        <p style="margin-top:10px;">
            <button type="submit">Lưu biến thể</button>
        </p>
    </form>
</c:if>

<script>
    // Toggle hiển thị khối giá base khi có biến thể
    const hasVariantsEl = document.getElementById('hasVariants');
    const noVariant = document.getElementById('noVariantBlock');
    const basePriceBlock = document.getElementById('basePriceBlock');

    function toggleVariantBlocks() {
        if (!hasVariantsEl) return;
        if (hasVariantsEl.checked) {
            noVariant.style.display = 'none';
            basePriceBlock.style.display = '';
        } else {
            noVariant.style.display = '';
            basePriceBlock.style.display = 'none';
        }
    }
    if (hasVariantsEl) {
        hasVariantsEl.addEventListener('change', toggleVariantBlocks);
        toggleVariantBlocks();
    }

    // Thêm dòng biến thể mới (không có variantId -> service hiểu là tạo mới)
    function addVariantRow() {
        const tbody = document.getElementById('variantTbody');
        const tr = document.createElement('tr');
        tr.innerHTML = `
        <td>Mới</td>
        <td><input type="text" name="variantName" placeholder="VD: Màu Đỏ / 128GB" style="width:95%;" required/></td>
        <td><input type="number" step="0.01" name="variantPrice" placeholder="trống = dùng giá cơ bản" style="width:95%;"/></td>
        <td>(chưa có)</td>
        <td>
            <select name="variantImageFromGallery">
                <option value="">-- không chọn --</option>
            </select>
        </td>
        <td><input type="file" name="variantImage" accept="image/*"/></td>
        <td style="text-align:center;"><button type="button" onclick="this.closest('tr').remove()">X</button></td>
    `;

        // lấy danh sách ảnh từ các checkbox removeImageUrl
        const select = tr.querySelector('select[name="variantImageFromGallery"]');
        document.querySelectorAll('input[name="removeImageUrl"]').forEach(cb => {
            const opt = document.createElement('option');
            opt.value = cb.value;
            opt.textContent = cb.value;
            select.appendChild(opt);
        });

        tbody.appendChild(tr);
    }

</script>
