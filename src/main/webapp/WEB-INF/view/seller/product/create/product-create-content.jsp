<%@ page contentType="text/html; charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

        <!-- Modern Product Creation Page -->
        <div class="product-create-container">
            <!-- Page Header with Progress -->
            <div class="page-header-card">
                <div class="page-header-content">
                    <h1 class="page-title">
                        <i class="fas fa-plus-circle"></i>
                        Tạo sản phẩm mới
                    </h1>
                    <p class="page-description">Thêm sản phẩm vào cửa hàng của bạn với các thông tin chi tiết</p>
                </div>

                <!-- Progress Steps -->
                <div class="progress-steps">
                    <div class="step active">
                        <div class="step-circle">
                            <i class="fas fa-info-circle"></i>
                        </div>
                        <span class="step-label">Thông tin cơ bản</span>
                    </div>
                    <div class="step-line"></div>
                    <div class="step">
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

            <!-- Success Message -->
            <c:if test="${param.createdId != null}">
                <div class="alert alert-success alert-modern">
                    <i class="fas fa-check-circle"></i>
                    <div class="alert-content">
                        <strong>Thành công!</strong>
                        <p>Đã tạo sản phẩm ID: <span class="highlight">${param.createdId}</span></p>
                    </div>
                </div>
            </c:if>

            <!-- Shop Selection Card -->
            <div class="form-card">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-store"></i>
                        Chọn cửa hàng
                    </h3>
                </div>
                <div class="card-body">
                    <form method="get" action="" class="shop-selector-form">
                        <div class="shop-selector">
                            <label class="form-label">Cửa hàng <span class="required">*</span></label>
                            <div class="select-wrapper">
                                <select name="shopId" onchange="this.form.submit()" class="form-select">
                                    <option value="">-- Chọn cửa hàng --</option>
                                    <c:forEach items="${shops}" var="s">
                                        <option value="${s.id}" <c:if test="${form.shopId==s.id}">selected</c:if>>
                                            <i class="fas fa-store"></i> [${s.id}] ${s.displayName}
                                        </option>
                                    </c:forEach>
                                </select>
                                <i class="fas fa-chevron-down select-icon"></i>
                            </div>
                        </div>
                    </form>

                    <c:if test="${form.shopId == null}">
                        <div class="alert alert-warning alert-modern">
                            <i class="fas fa-exclamation-triangle"></i>
                            <div class="alert-content">
                                <strong>Chú ý!</strong>
                                <p>Vui lòng chọn cửa hàng trước khi tạo sản phẩm</p>
                            </div>
                        </div>
                    </c:if>
                </div>
            </div>

            <!-- Main Product Form -->
            <c:if test="${form.shopId != null}">
                <form method="post" enctype="multipart/form-data" class="product-form" id="productForm">
                    <c:if test="${_csrf != null}">
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                    </c:if>
                    <input type="hidden" name="shopId" value="${form.shopId}" />

                    <!-- Basic Information Card -->
                    <div class="form-card">
                        <div class="card-header">
                            <h3 class="card-title">
                                <i class="fas fa-info-circle"></i>
                                Thông tin cơ bản
                            </h3>
                        </div>
                        <div class="card-body">
                            <div class="form-grid">
                                <!-- Product Name -->
                                <div class="form-group">
                                    <label class="form-label">Tên sản phẩm <span class="required">*</span></label>
                                    <div class="input-wrapper">
                                        <input type="text" name="name" value="${form.name}" class="form-input"
                                            placeholder="Nhập tên sản phẩm..." required />
                                        <div class="char-counter">
                                            <span class="current">0</span>/<span class="max">120</span>
                                        </div>
                                    </div>
                                    <small class="form-hint">Tên sản phẩm nên rõ ràng, dễ hiểu và tối đa 120 ký
                                        tự</small>
                                </div>

                                <!-- Description -->
                                <div class="form-group">
                                    <label class="form-label">Mô tả sản phẩm</label>
                                    <div class="textarea-wrapper">
                                        <textarea name="description" rows="5" class="form-textarea"
                                            placeholder="Mô tả chi tiết về sản phẩm của bạn...">${form.description}</textarea>
                                        <div class="char-counter">
                                            <span class="current">0</span>/<span class="max">3000</span>
                                        </div>
                                    </div>
                                    <small class="form-hint">Mô tả chi tiết sẽ giúp khách hàng hiểu rõ hơn về sản
                                        phẩm</small>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Category Selection Card -->
                    <div class="form-card">
                        <div class="card-header">
                            <h3 class="card-title">
                                <i class="fas fa-tags"></i>
                                Danh mục sản phẩm
                            </h3>
                        </div>
                        <div class="card-body">
                            <div class="category-grid">
                                <c:forEach items="${categories}" var="cat">
                                    <label class="category-item">
                                        <input type="checkbox" name="categoryIds" value="${cat.id}"
                                            class="category-checkbox" />
                                        <div class="category-card">
                                            <i class="fas fa-tag category-icon"></i>
                                            <span class="category-name">${cat.name}</span>
                                            <div class="checkmark">
                                                <i class="fas fa-check"></i>
                                            </div>
                                        </div>
                                    </label>
                                </c:forEach>
                            </div>
                            <small class="form-hint">Chọn danh mục phù hợp để khách hàng dễ dàng tìm thấy sản
                                phẩm</small>
                        </div>
                    </div>

                    <!-- Image Upload Card -->
                    <div class="form-card">
                        <div class="card-header">
                            <h3 class="card-title">
                                <i class="fas fa-images"></i>
                                Hình ảnh sản phẩm
                            </h3>
                        </div>
                        <div class="card-body">
                            <div class="image-upload-area">
                                <input type="file" name="images" multiple accept="image/*" class="image-input"
                                    id="imageInput" />
                                <label for="imageInput" class="image-upload-label">
                                    <div class="upload-content">
                                        <i class="fas fa-cloud-upload-alt upload-icon"></i>
                                        <h4>Kéo thả hoặc click để chọn ảnh</h4>
                                        <p>Tối đa 10 ảnh, kích thước tối đa 5MB mỗi ảnh</p>
                                        <div class="upload-button">
                                            <i class="fas fa-plus"></i>
                                            Chọn ảnh
                                        </div>
                                    </div>
                                </label>
                            </div>
                            <div class="image-preview-container" id="imagePreview"></div>
                            <small class="form-hint">
                                <i class="fas fa-info-circle"></i>
                                Ảnh đầu tiên sẽ là ảnh đại diện. Định dạng: JPG, PNG, WEBP
                            </small>
                        </div>
                    </div>

                    <!-- Pricing & Variants Card -->
                    <div class="form-card pricing-card">
                        <div class="card-header">
                            <h3 class="card-title">
                                <i class="fas fa-tag"></i>
                                Định giá & Biến thể sản phẩm
                            </h3>
                            <div class="card-subtitle">
                                Thiết lập giá cả và các tùy chọn cho sản phẩm của bạn
                            </div>
                        </div>
                        <div class="card-body">
                            <!-- Variant Toggle Section -->
                            <div class="variant-toggle-section">
                                <div class="toggle-container">
                                    <label class="toggle-switch-modern">
                                        <input type="checkbox" name="hasVariants" value="true" id="variantToggle" />
                                        <span class="toggle-slider-modern">
                                            <span class="toggle-button"></span>
                                        </span>
                                    </label>
                                    <div class="toggle-content">
                                        <h4 class="toggle-title">Sản phẩm có nhiều biến thể</h4>
                                        <p class="toggle-description">
                                            Bật tùy chọn này nếu sản phẩm có các phiên bản khác nhau như màu sắc, kích
                                            thước, dung lượng...
                                        </p>
                                    </div>
                                </div>
                            </div>

                            <!-- Simple Pricing Section -->
                            <div id="simplePricing" class="pricing-section active">
                                <div class="pricing-header">
                                    <h4 class="section-title">
                                        <i class="fas fa-dollar-sign"></i>
                                        Thiết lập giá bán
                                    </h4>
                                    <p class="section-description">Nhập giá bán cho sản phẩm đơn giản (không có biến
                                        thể)</p>
                                </div>

                                <div class="price-input-group">
                                    <label class="form-label">Giá bán <span class="required">*</span></label>
                                    <div class="price-input-container">
                                        <div class="price-input-wrapper">
                                            <span class="currency-symbol">₫</span>
                                            <input type="number" step="1000" name="price" value="${form.price}"
                                                class="form-input price-input" placeholder="Nhập giá sản phẩm..."
                                                min="0" max="999999999" />
                                            <div class="price-helper">
                                                <span class="price-format">VNĐ</span>
                                            </div>
                                        </div>
                                        <div class="price-suggestions">
                                            <button type="button" class="price-suggestion"
                                                data-price="50000">50K</button>
                                            <button type="button" class="price-suggestion"
                                                data-price="100000">100K</button>
                                            <button type="button" class="price-suggestion"
                                                data-price="200000">200K</button>
                                            <button type="button" class="price-suggestion"
                                                data-price="500000">500K</button>
                                        </div>
                                    </div>
                                    <div class="price-validation-message"></div>
                                    <small class="form-hint">
                                        <i class="fas fa-info-circle"></i>
                                        Giá nên hợp lý và cạnh tranh so với thị trường
                                    </small>
                                </div>
                            </div>

                            <!-- Variant Configuration Section -->
                            <div id="variantConfig" class="variant-section" style="display: none;">
                                <div class="variant-header">
                                    <h4 class="section-title">
                                        <i class="fas fa-palette"></i>
                                        Cấu hình biến thể sản phẩm
                                    </h4>
                                    <p class="section-description">Tạo các tùy chọn khác nhau cho sản phẩm như màu sắc,
                                        kích thước, phong cách...</p>
                                </div>

                                <div class="variant-groups">
                                    <!-- Variant Group 1 -->
                                    <div class="variant-group" data-group="1">
                                        <div class="variant-group-header">
                                            <h5 class="group-title">
                                                <span class="group-number">1</span>
                                                <i class="fas fa-palette"></i>
                                                Nhóm biến thể đầu tiên
                                                <span class="required-badge">Bắt buộc</span>
                                            </h5>
                                            <p class="group-description">Thiết lập nhóm biến thể chính cho sản phẩm</p>
                                        </div>

                                        <div class="group-inputs">
                                            <div class="input-row">
                                                <div class="form-group">
                                                    <label class="form-label">
                                                        <i class="fas fa-tag"></i>
                                                        Tên nhóm <span class="required">*</span>
                                                    </label>
                                                    <input type="text" name="group1Name"
                                                        class="form-input variant-name-input"
                                                        placeholder="VD: Màu sắc, Kích thước, Chất liệu..."
                                                        maxlength="50" />
                                                    <div class="input-suggestions">
                                                        <button type="button" class="suggestion-btn"
                                                            data-value="Màu sắc">Màu sắc</button>
                                                        <button type="button" class="suggestion-btn"
                                                            data-value="Kích thước">Kích thước</button>
                                                        <button type="button" class="suggestion-btn"
                                                            data-value="Chất liệu">Chất liệu</button>
                                                    </div>
                                                </div>

                                                <div class="form-group">
                                                    <label class="form-label">
                                                        <i class="fas fa-list"></i>
                                                        Các tùy chọn <span class="required">*</span>
                                                    </label>
                                                    <div class="values-input-container">
                                                        <input type="text" name="group1Values"
                                                            class="form-input variant-values-input"
                                                            placeholder="VD: Đỏ, Xanh, Vàng (phân cách bằng dấu phẩy)"
                                                            maxlength="500" />
                                                        <div class="values-count">
                                                            <span class="count">0</span> tùy chọn
                                                        </div>
                                                    </div>
                                                    <div class="values-preview"></div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Variant Group 2 -->
                                    <div class="variant-group optional-group" data-group="2">
                                        <div class="variant-group-header">
                                            <h5 class="group-title">
                                                <span class="group-number">2</span>
                                                <i class="fas fa-tags"></i>
                                                Nhóm biến thể thứ hai
                                                <span class="optional-badge">Tùy chọn</span>
                                            </h5>
                                            <p class="group-description">Thêm nhóm biến thể thứ hai để tạo tổ hợp đa
                                                dạng hơn</p>
                                        </div>

                                        <div class="group-inputs">
                                            <div class="input-row">
                                                <div class="form-group">
                                                    <label class="form-label">
                                                        <i class="fas fa-tag"></i>
                                                        Tên nhóm
                                                    </label>
                                                    <input type="text" name="group2Name"
                                                        class="form-input variant-name-input"
                                                        placeholder="VD: Size, Dung lượng, Phiên bản..."
                                                        maxlength="50" />
                                                    <div class="input-suggestions">
                                                        <button type="button" class="suggestion-btn"
                                                            data-value="Size">Size</button>
                                                        <button type="button" class="suggestion-btn"
                                                            data-value="Dung lượng">Dung lượng</button>
                                                        <button type="button" class="suggestion-btn"
                                                            data-value="Phiên bản">Phiên bản</button>
                                                    </div>
                                                </div>

                                                <div class="form-group">
                                                    <label class="form-label">
                                                        <i class="fas fa-list"></i>
                                                        Các tùy chọn
                                                    </label>
                                                    <div class="values-input-container">
                                                        <input type="text" name="group2Values"
                                                            class="form-input variant-values-input"
                                                            placeholder="VD: S, M, L, XL (phân cách bằng dấu phẩy)"
                                                            maxlength="500" />
                                                        <div class="values-count">
                                                            <span class="count">0</span> tùy chọn
                                                        </div>
                                                    </div>
                                                    <div class="values-preview"></div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- Variant Preview -->
                                <div class="variant-preview-section">
                                    <h5 class="preview-title">
                                        <i class="fas fa-eye"></i>
                                        Xem trước biến thể
                                    </h5>
                                    <div class="variants-preview-container">
                                        <div class="preview-placeholder">
                                            <i class="fas fa-cube"></i>
                                            <p>Nhập thông tin nhóm biến thể để xem trước các tổ hợp sẽ được tạo</p>
                                        </div>
                                        <div class="variants-grid" style="display: none;"></div>
                                    </div>
                                    <div class="variant-summary">
                                        <span class="summary-text">Tổng cộng: <strong class="variant-count">0</strong>
                                            biến thể sẽ được tạo</span>
                                    </div>
                                </div>
                            </div>

                            <!-- Pricing Summary -->
                            <div class="pricing-summary-section">
                                <div class="summary-card">
                                    <h5 class="summary-title">
                                        <i class="fas fa-calculator"></i>
                                        Tóm tắt định giá
                                    </h5>
                                    <div class="summary-content" id="pricingSummary">
                                        <p class="summary-item">
                                            <span class="label">Loại sản phẩm:</span>
                                            <span class="value" id="productType">Sản phẩm đơn giản</span>
                                        </p>
                                        <div id="simplePricingSummary">
                                            <p class="summary-item">
                                                <span class="label">Giá bán:</span>
                                                <span class="value price-value" id="simplePrice">Chưa nhập</span>
                                            </p>
                                        </div>
                                        <div id="variantPricingSummary" style="display: none;">
                                            <p class="summary-item">
                                                <span class="label">Số biến thể:</span>
                                                <span class="value" id="variantCount">0</span>
                                            </p>
                                            <p class="summary-item">
                                                <span class="label">Giá sẽ được thiết lập:</span>
                                                <span class="value">Ở bước tiếp theo</span>
                                            </p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Action Buttons -->
                    <div class="form-actions">
                        <div class="action-buttons">
                            <button type="button" class="btn btn-outline" onclick="history.back()">
                                <i class="fas fa-arrow-left"></i>
                                Quay lại
                            </button>

                            <div class="primary-actions">
                                <button type="submit"
                                    formaction="${pageContext.request.contextPath}/seller/products/create"
                                    class="btn btn-primary" id="saveDirectBtn">
                                    <i class="fas fa-save"></i>
                                    Lưu sản phẩm
                                </button>

                                <button type="submit"
                                    formaction="${pageContext.request.contextPath}/seller/products/create-preview"
                                    class="btn btn-primary" id="continueBtn" style="display: none;">
                                    <i class="fas fa-arrow-right"></i>
                                    Tiếp tục tạo biến thể
                                </button>
                            </div>
                        </div>
                    </div>
                </form>
            </c:if>
        </div>