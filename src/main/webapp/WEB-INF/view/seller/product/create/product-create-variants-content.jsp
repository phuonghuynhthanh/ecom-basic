<%@ page contentType="text/html; charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

        <!-- Product Variants Creation Page -->
        <div class="product-variants-container">
            <!-- Page Header with Progress -->
            <div class="page-header-card">
                <div class="page-header-content">
                    <h1 class="page-title">
                        <i class="fas fa-palette"></i>
                        Tạo biến thể sản phẩm
                    </h1>
                    <p class="page-description">Thiết lập giá và hình ảnh cho từng biến thể của sản phẩm</p>
                </div>

                <!-- Progress Steps -->
                <div class="progress-steps">
                    <div class="step completed">
                        <div class="step-circle">
                            <i class="fas fa-check"></i>
                        </div>
                        <span class="step-label">Thông tin cơ bản</span>
                    </div>
                    <div class="step-line completed"></div>
                    <div class="step active">
                        <div class="step-circle">
                            <i class="fas fa-palette"></i>
                        </div>
                        <span class="step-label">Biến thể</span>
                    </div>
                    <div class="step-line"></div>
                    <div class="step">
                        <div class="step-circle">
                            <i class="fas fa-check"></i>
                        </div>
                        <span class="step-label">Hoàn thành</span>
                    </div>
                </div>
            </div>

            <!-- Product Summary Card -->
            <div class="form-card">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-info-circle"></i>
                        Thông tin sản phẩm
                    </h3>
                </div>
                <div class="card-body">
                    <div class="product-summary">
                        <div class="product-info">
                            <h4 class="product-name">${form.name}</h4>
                            <p class="product-description">${form.description}</p>
                        </div>
                        <div class="variant-summary">
                            <div class="summary-item">
                                <span class="label">Tổng số biến thể:</span>
                                <span class="value highlight">${variantRows.size()}</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Variants Configuration Form -->
            <form method="post" enctype="multipart/form-data"
                action="${pageContext.request.contextPath}/seller/products/create" class="variants-form"
                id="variantsForm">

                <c:if test="${_csrf != null}">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                </c:if>

                <!-- Hidden fields to preserve data from step 1 -->
                <input type="hidden" name="shopId" value="${form.shopId}" />
                <input type="hidden" name="name" value="${form.name}" />
                <input type="hidden" name="description" value="${form.description}" />
                <input type="hidden" name="hasVariants" value="true" />

                <c:forEach items="${form.categoryIds}" var="cid">
                    <input type="hidden" name="categoryIds" value="${cid}" />
                </c:forEach>

                <c:forEach items="${imageUrls}" var="img">
                    <input type="hidden" name="imageUrls" value="${img}" />
                </c:forEach>

                <input type="hidden" name="group1Name" value="${form.group1Name}" />
                <input type="hidden" name="group1Values" value="${form.group1Values}" />
                <input type="hidden" name="group2Name" value="${form.group2Name}" />
                <input type="hidden" name="group2Values" value="${form.group2Values}" />

                <!-- Variants Table Card -->
                <div class="form-card">
                    <div class="card-header">
                        <h3 class="card-title">
                            <i class="fas fa-table"></i>
                            Cấu hình biến thể
                        </h3>
                        <div class="card-actions">
                            <button type="button" class="btn btn-secondary btn-sm fill-prices-btn">
                                <i class="fas fa-fill"></i>
                                Điền giá hàng loạt
                            </button>
                        </div>
                    </div>
                    <div class="card-body">
                        <!-- Bulk Actions -->
                        <div class="bulk-actions-panel">
                            <div class="bulk-action-item">
                                <label class="form-label">Áp dụng giá cho tất cả:</label>
                                <div class="price-input-wrapper">
                                    <span class="currency">₫</span>
                                    <input type="number" step="1000" id="bulkPrice" class="form-input price-input"
                                        placeholder="0" />
                                </div>
                                <button type="button" class="btn btn-outline btn-sm apply-bulk-price-btn">
                                    <i class="fas fa-copy"></i>
                                    Áp dụng
                                </button>
                            </div>
                        </div>

                        <!-- Variants Table -->
                        <div class="variants-table-container">
                            <div class="variants-table">
                                <div class="table-header">
                                    <div class="header-cell variant-info">Biến thể</div>
                                    <div class="header-cell variant-price">Giá bán <span class="required">*</span></div>
                                    <div class="header-cell variant-image">Hình ảnh</div>
                                    <div class="header-cell variant-actions">Thao tác</div>
                                </div>

                                <div class="table-body">
                                    <c:forEach items="${variantRows}" var="row" varStatus="st">
                                        <div class="table-row" data-index="${st.index}">
                                            <!-- Hidden inputs for variant data -->
                                            <input type="hidden" name="v_g1_name" value="${row.g1Name}" />
                                            <input type="hidden" name="v_g1_value" value="${row.g1Value}" />
                                            <input type="hidden" name="v_g2_name" value="${row.g2Name}" />
                                            <input type="hidden" name="v_g2_value" value="${row.g2Value}" />

                                            <!-- Variant Info -->
                                            <div class="table-cell variant-info">
                                                <div class="variant-display">
                                                    <div class="variant-name">${row.display}</div>
                                                    <div class="variant-details">
                                                        <c:if test="${not empty row.g1Name}">
                                                            <span class="variant-tag">${row.g1Name}:
                                                                ${row.g1Value}</span>
                                                        </c:if>
                                                        <c:if test="${not empty row.g2Name}">
                                                            <span class="variant-tag">${row.g2Name}:
                                                                ${row.g2Value}</span>
                                                        </c:if>
                                                    </div>
                                                </div>
                                            </div>

                                            <!-- Price Input -->
                                            <div class="table-cell variant-price">
                                                <div class="price-input-wrapper">
                                                    <span class="currency">₫</span>
                                                    <input type="number" step="1000" name="v_price"
                                                        class="form-input price-input variant-price-input"
                                                        placeholder="Nhập giá..." required />
                                                </div>
                                                <div class="price-validation"></div>
                                            </div>

                                            <!-- Image Upload -->
                                            <div class="table-cell variant-image">
                                                <div class="image-upload-cell">
                                                    <input type="file" name="v_image" accept="image/*"
                                                        class="variant-image-input" id="variantImage${st.index}" />
                                                    <label for="variantImage${st.index}" class="image-upload-btn">
                                                        <i class="fas fa-camera"></i>
                                                        <span>Chọn ảnh</span>
                                                    </label>
                                                    <div class="image-preview" id="preview${st.index}"></div>
                                                </div>
                                            </div>

                                            <!-- Actions -->
                                            <div class="table-cell variant-actions">
                                                <button type="button" class="btn btn-icon copy-price-btn"
                                                    data-index="${st.index}" title="Sao chép giá từ biến thể trước">
                                                    <i class="fas fa-copy"></i>
                                                </button>
                                                <button type="button" class="btn btn-icon clear-variant-btn"
                                                    data-index="${st.index}" title="Xóa dữ liệu biến thể">
                                                    <i class="fas fa-trash"></i>
                                                </button>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </div>
                        </div>

                        <!-- Validation Summary -->
                        <div class="validation-summary" id="validationSummary">
                            <div class="summary-item">
                                <i class="fas fa-info-circle"></i>
                                <span>Đã cấu hình: <span id="configuredCount">0</span>/${variantRows.size()} biến
                                    thể</span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Action Buttons -->
                <div class="form-actions">
                    <div class="action-buttons">
                        <button type="button" class="btn btn-secondary back-btn">
                            <i class="fas fa-arrow-left"></i>
                            Quay lại
                        </button>

                        <div class="primary-actions">
                            <button type="button" class="btn btn-outline save-draft-btn">
                                <i class="fas fa-save"></i>
                                Lưu nháp
                            </button>

                            <button type="submit" class="btn btn-primary" id="submitBtn">
                                <i class="fas fa-check"></i>
                                Hoàn thành tạo sản phẩm
                            </button>
                        </div>
                    </div>
                </div>
            </form>
        </div>

        <!-- Loading Overlay -->
        <div class="loading-overlay" id="loadingOverlay" style="display: none;">
            <div class="loading-content">
                <div class="spinner"></div>
                <p>Đang tạo sản phẩm...</p>
            </div>
        </div>