<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<h2>Tạo sản phẩm</h2>

<c:if test="${param.createdId != null}">
    <p style="color:green;">Đã tạo sản phẩm ID = ${param.createdId}</p>
</c:if>

<form method="post" enctype="multipart/form-data"
      action="${pageContext.request.contextPath}/seller/products">
    <c:if test="${_csrf != null}">
        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
    </c:if>

    <input type="hidden" name="shopId" value="${form.shopId}"/>

    <p>
        <label>Tên sản phẩm:</label><br/>
        <input type="text" name="name" value="${form.name}" required/>
    </p>

    <p>
        <label>Mô tả:</label><br/>
        <textarea name="description" rows="4" cols="60">${form.description}</textarea>
    </p>

    <p>
        <label>Danh mục:</label><br/>
        <c:forEach items="${categories}" var="cat">
            <label style="margin-right:12px;">
                <input type="checkbox" name="categoryIds" value="${cat.id}"/>
                    ${cat.name}
            </label>
        </c:forEach>
    </p>

    <p>
        <label>Ảnh sản phẩm (nhiều ảnh):</label><br/>
        <input type="file" name="images" multiple accept="image/*"/>
        <br/><small>Ảnh sẽ lưu tại /resources/images/products/${form.shopId}/</small>
    </p>

    <hr/>

    <p>
        <label>
            <input id="hasVariants" type="checkbox" name="hasVariants" value="true"
                   <c:if test="${form.hasVariants}">checked</c:if> />
            Sản phẩm có biến thể
        </label>
    </p>

    <!-- Khi KHÔNG có biến thể -->
    <div id="noVariantBlock">
        <p>
            <label>Giá (khi KHÔNG có biến thể):</label><br/>
            <input type="number" step="0.01" name="price" value="${form.price}"/>
        </p>
    </div>

    <!-- Khi CÓ biến thể -->
    <div id="variantBlock" style="display:none;">
        <p><b>Biến thể</b> (mỗi dòng là 1 biến thể. Ví dụ: “Màu Đỏ”, “Size M”, “128GB” ...)</p>

        <table border="1" cellpadding="6" cellspacing="0" width="100%">
            <thead>
            <tr>
                <th style="width:40%;">Tên biến thể</th>
                <th style="width:20%;">Giá (tuỳ chọn)</th>
                <th style="width:30%;">Ảnh (tuỳ chọn)</th>
                <th style="width:10%;">Xoá</th>
            </tr>
            </thead>
            <tbody id="variantTbody">
            </tbody>
        </table>

        <p style="margin-top:10px;">
            <button type="button" onclick="addVariantRow()">+ Thêm biến thể</button>
        </p>
    </div>

    <p>
        <button type="submit">Tạo sản phẩm</button>
    </p>
</form>

<script>
    const hasVariantsEl = document.getElementById('hasVariants');
    const noVariant = document.getElementById('noVariantBlock');
    const variantBlock = document.getElementById('variantBlock');
    const tbody = document.getElementById('variantTbody');

    function toggleVariant() {
        if (hasVariantsEl.checked) {
            noVariant.style.display = 'none';
            variantBlock.style.display = '';
            if (tbody.children.length === 0) addVariantRow();
        } else {
            noVariant.style.display = '';
            variantBlock.style.display = 'none';
        }
    }

    function addVariantRow(nameVal = '', priceVal = '') {
        const tr = document.createElement('tr');
        tr.innerHTML = `
          <td><input type="text" name="variantName" placeholder="VD: Màu Đỏ / 128GB" style="width:95%;" value="${nameVal}" required/></td>
          <td><input type="number" step="0.01" name="variantPrice" placeholder="để trống = dùng giá cơ bản" style="width:95%;" value="${priceVal}"/></td>
          <td><input type="file" name="variantImage" accept="image/*"/></td>
          <td style="text-align:center;"><button type="button" onclick="this.closest('tr').remove()">X</button></td>
        `;
        tbody.appendChild(tr);
    }

    hasVariantsEl.addEventListener('change', toggleVariant);
    // init
    toggleVariant();
</script>
