<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

        <!-- Product Create Content -->
        <div class="seller-product-create">
            <!-- Page Header -->
            <div class="seller-page-header">
                <div class="container-fluid">
                    <div class="row align-items-center">
                        <div class="col">
                            <h1 class="page-title">
                                <i class="fas fa-plus-circle me-3"></i>
                                Thêm sản phẩm mới
                            </h1>
                            <p class="page-subtitle">
                                Bước 1: Thông tin cơ bản và biến thể sản phẩm
                            </p>
                        </div>
                        <div class="col-auto">
                            <a href="<c:url value='/seller/products'/>" class="btn btn-outline-light">
                                <i class="fas fa-arrow-left"></i>
                                Quay lại danh sách
                            </a>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Success Message -->
            <c:if test="${param.createdId != null}">
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="fas fa-check-circle me-2"></i>
                    Đã tạo sản phẩm thành công với ID: <strong>${param.createdId}</strong>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <!-- Shop Selection -->
            <div class="seller-card mb-4">
                <h5 class="card-title">Chọn cửa hàng</h5>
                <form method="get" action="" class="shop-selection-form">
                    <div class="row align-items-center">
                        <div class="col-md-6">
                            <select name="shopId" onchange="this.form.submit()" class="form-select">
                                <option value="">-- Chọn cửa hàng --</option>
                                <c:forEach items="${shops}" var="s">
                                    <option value="${s.id}" <c:if test="${form.shopId==s.id}">selected</c:if>>
                                        [${s.id}] ${s.displayName}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-md-6">
                            <small class="text-muted">Vui lòng chọn cửa hàng để tiếp tục tạo sản phẩm</small>
                        </div>
                    </div>
                </form>
            </div>

            <!-- Warning if no shop selected -->
            <c:if test="${form.shopId == null}">
                <div class="alert alert-warning" role="alert">
                    <i class="fas fa-exclamation-triangle me-2"></i>
                    <strong>Cần chọn cửa hàng!</strong> Hãy chọn cửa hàng trước khi tạo sản phẩm.
                </div>
            </c:if>

            <!-- Product Creation Form -->
            <c:if test="${form.shopId != null}">
                <form method="post" enctype="multipart/form-data" class="product-create-form">
                    <c:if test="${_csrf != null}">
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                    </c:if>
                    <input type="hidden" name="shopId" value="${form.shopId}" />

                    <!-- Basic Information -->
                    <div class="seller-card mb-4">
                        <h5 class="card-title">Thông tin cơ bản</h5>
                        <div class="row">
                            <div class="col-md-8">
                                <div class="mb-3">
                                    <label for="productName" class="form-label">Tên sản phẩm <span
                                            class="text-danger">*</span></label>
                                    <input type="text" class="form-control" id="productName" name="name"
                                        value="${form.name}" required placeholder="Nhập tên sản phẩm..." />
                                </div>

                                <div class="mb-3">
                                    <label for="productDescription" class="form-label">Mô tả sản phẩm</label>
                                    <textarea class="form-control" id="productDescription" name="description" rows="4"
                                        placeholder="Mô tả chi tiết về sản phẩm...">${form.description}</textarea>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="mb-3">
                                    <label class="form-label">Danh mục sản phẩm</label>
                                    <div class="category-checkboxes">
                                        <c:forEach items="${categories}" var="cat">
                                            <div class="form-check">
                                                <input class="form-check-input" type="checkbox" name="categoryIds"
                                                    value="${cat.id}" id="cat_${cat.id}" />
                                                <label class="form-check-label" for="cat_${cat.id}">
                                                    ${cat.name}
                                                </label>
                                            </div>
                                        </c:forEach>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Product Images -->
                    <div class="seller-card mb-4">
                        <h5 class="card-title">Hình ảnh sản phẩm</h5>
                        <div class="image-upload-area">
                            <input type="file" name="images" multiple accept="image/*" class="form-control"
                                id="productImages" />
                            <div class="upload-info mt-2">
                                <small class="text-muted">
                                    <i class="fas fa-info-circle"></i>
                                    Có thể chọn nhiều ảnh. Ảnh sẽ được lưu vào thư mục:
                                    /resources/images/products/${form.shopId}/
                                </small>
                            </div>
                        </div>
                    </div>

                    <!-- Variant Configuration -->
                    <div class="seller-card mb-4">
                        <h5 class="card-title">Cấu hình biến thể</h5>

                        <div class="form-check form-switch mb-4">
                            <input class="form-check-input" type="checkbox" name="hasVariants" value="true"
                                id="hasVariantsSwitch" onchange="toggleVariantSections()" />
                            <label class="form-check-label" for="hasVariantsSwitch">
                                <strong>Sản phẩm có biến thể</strong>
                                <small class="d-block text-muted">Bật nếu sản phẩm có nhiều lựa chọn như màu sắc, kích
                                    thước...</small>
                            </label>
                        </div>

                        <!-- No Variant Block -->
                        <div id="noVariantBlock" class="variant-section">
                            <div class="alert alert-info">
                                <i class="fas fa-info-circle me-2"></i>
                                Sản phẩm đơn giản không có biến thể
                            </div>
                            <div class="row">
                                <div class="col-md-4">
                                    <label for="productPrice" class="form-label">Giá sản phẩm (VNĐ)</label>
                                    <div class="input-group">
                                        <input type="number" class="form-control" id="productPrice" name="price"
                                            value="${form.price}" step="1000" min="0" />
                                        <span class="input-group-text">₫</span>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Variant Block -->
                        <div id="variantBlock" class="variant-section d-none">
                            <div class="alert alert-warning">
                                <i class="fas fa-layer-group me-2"></i>
                                Cấu hình biến thể cho sản phẩm (tối đa 2 nhóm)
                            </div>

                            <!-- Variant Group 1 -->
                            <div class="variant-group mb-4">
                                <h6 class="fw-bold text-primary">
                                    <i class="fas fa-tag me-2"></i>Nhóm biến thể 1
                                </h6>
                                <div class="row">
                                    <div class="col-md-4">
                                        <label class="form-label">Tên nhóm</label>
                                        <input type="text" class="form-control" name="group1Name"
                                            placeholder="VD: Màu sắc" />
                                    </div>
                                    <div class="col-md-8">
                                        <label class="form-label">Giá trị (phân cách bằng dấu phẩy)</label>
                                        <input type="text" class="form-control" name="group1Values"
                                            placeholder="VD: Đỏ, Xanh, Vàng" />
                                    </div>
                                </div>
                            </div>

                            <!-- Variant Group 2 -->
                            <div class="variant-group mb-4">
                                <h6 class="fw-bold text-primary">
                                    <i class="fas fa-tag me-2"></i>Nhóm biến thể 2
                                </h6>
                                <div class="row">
                                    <div class="col-md-4">
                                        <label class="form-label">Tên nhóm</label>
                                        <input type="text" class="form-control" name="group2Name"
                                            placeholder="VD: Kích thước" />
                                    </div>
                                    <div class="col-md-8">
                                        <label class="form-label">Giá trị (phân cách bằng dấu phẩy)</label>
                                        <input type="text" class="form-control" name="group2Values"
                                            placeholder="VD: S, M, L, XL" />
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Form Actions -->
                    <div class="form-actions">
                        <div class="d-flex justify-content-between">
                            <a href="<c:url value='/seller/products'/>" class="btn btn-outline-secondary">
                                <i class="fas fa-times"></i>
                                Hủy bỏ
                            </a>
                            <button type="submit" class="btn btn-primary btn-lg">
                                <i class="fas fa-save"></i>
                                Tạo sản phẩm
                            </button>
                        </div>
                    </div>
                </form>
            </c:if>
        </div>

        <script>
            function toggleVariantSections() {
                const hasVariants = document.getElementById('hasVariantsSwitch').checked;
                const noVariantBlock = document.getElementById('noVariantBlock');
                const variantBlock = document.getElementById('variantBlock');

                if (hasVariants) {
                    noVariantBlock.classList.add('d-none');
                    variantBlock.classList.remove('d-none');
                } else {
                    noVariantBlock.classList.remove('d-none');
                    variantBlock.classList.add('d-none');
                }
            }

            // Initialize on page load
            document.addEventListener('DOMContentLoaded', function () {
                toggleVariantSections();
            });
        </script>