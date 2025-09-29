<%@ page contentType="text/html; charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

        <h2>Tạo sản phẩm (Bước 1)</h2>

        <c:if test="${param.createdId != null}">
            <p style="color:green;">Đã tạo sản phẩm ID = ${param.createdId}</p>
        </c:if>

        <form method="get" action="">
            <label>Chọn Shop (test):</label>
            <select name="shopId" onchange="this.form.submit()">
                <option value="">-- chọn --</option>
                <c:forEach items="${shops}" var="s">
                    <option value="${s.id}" <c:if test="${form.shopId==s.id}">selected</c:if>>
                        [${s.id}] ${s.displayName}
                    </option>
                </c:forEach>
            </select>
        </form>

        <c:if test="${form.shopId == null}">
            <p style="color:red;">Hãy chọn Shop trước khi tạo.</p>
        </c:if>

        <form method="post" enctype="multipart/form-data">
            <c:if test="${_csrf != null}">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
            </c:if>

            <input type="hidden" name="shopId" value="${form.shopId}" />

            <p>
                <label>Tên sản phẩm:</label><br />
                <input type="text" name="name" value="${form.name}" required />
            </p>

            <p>
                <label>Mô tả:</label><br />
                <textarea name="description" rows="4" cols="60">${form.description}</textarea>
            </p>

            <p>
                <label>Danh mục:</label><br />
                <c:forEach items="${categories}" var="cat">
                    <label style="margin-right:12px;">
                        <input type="checkbox" name="categoryIds" value="${cat.id}" />
                        ${cat.name}
                    </label>
                </c:forEach>
            </p>

            <p>
                <label>Ảnh sản phẩm (nhiều ảnh):</label><br />
                <input type="file" name="images" multiple accept="image/*" />
                <br /><small>Ảnh sẽ lưu vào /resources/images/products/{shopId}/</small>
            </p>

            <hr />

            <p>
                <label>
                    <input type="checkbox" name="hasVariants" value="true" />
                    Sản phẩm có biến thể
                </label>
            </p>

            <div id="noVariantBlock">
                <p>
                    <label>Giá (khi KHÔNG có biến thể):</label><br />
                    <input type="number" step="0.01" name="price" value="${form.price}" />
                </p>
            </div>

            <div id="variantBlock">
                <p><b>Nhóm biến thể 1 (tuỳ chọn):</b></p>
                <p>
                    Tên nhóm: <input type="text" name="group1Name" placeholder="VD: Màu" />
                    &nbsp; Giá trị (CSV): <input type="text" name="group1Values" placeholder="VD: Đỏ, Xanh" />
                </p>

                <p><b>Nhóm biến thể 2 (tuỳ chọn):</b></p>
                <p>
                    Tên nhóm: <input type="text" name="group2Name" placeholder="VD: Size" />
                    &nbsp; Giá trị (CSV): <input type="text" name="group2Values" placeholder="VD: S, M, L" />
                </p>
            </div>

            <p>
                <!-- Lưu luôn (không biến thể) -->
                <button type="submit" formaction="${pageContext.request.contextPath}/seller/products/create">
                    Lưu ngay (không biến thể)
                </button>

                <!-- Nếu có biến thể thì bấm nút này để sang B2 -->
                <button type="submit" formaction="${pageContext.request.contextPath}/seller/products/create-preview">
                    Tiếp tục tạo biến thể
                </button>
            </p>
        </form>