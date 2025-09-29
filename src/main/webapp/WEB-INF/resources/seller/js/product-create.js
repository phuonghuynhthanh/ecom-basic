/**
 * Modern Product Creation JavaScript
 * Enhanced UX/UI interactions for product creation
 */

document.addEventListener("DOMContentLoaded", function () {
  initializeProductCreate();
});

function initializeProductCreate() {
  // Initialize all components
  setupCharacterCounters();
  setupVariantToggle();
  setupImageUpload();
  setupPriceFormatting();
  setupFormValidation();
  setupCategorySelection();
  setupShopSelection();
}

/**
 * Character counter functionality
 */
function setupCharacterCounters() {
  const inputs = [
    { selector: 'input[name="name"]', max: 120 },
    { selector: 'textarea[name="description"]', max: 3000 },
  ];

  inputs.forEach((config) => {
    const input = document.querySelector(config.selector);
    if (input) {
      const counter = input
        .closest(".input-wrapper, .textarea-wrapper")
        ?.querySelector(".char-counter");
      if (counter) {
        setupCharCounter(input, counter, config.max);
      }
    }
  });
}

function setupCharCounter(input, counter, maxLength) {
  const current = counter.querySelector(".current");
  const max = counter.querySelector(".max");

  if (max) max.textContent = maxLength;

  function updateCounter() {
    const length = input.value.length;
    if (current) current.textContent = length;

    // Update counter styling
    counter.classList.toggle("warning", length > maxLength * 0.8);
    counter.classList.toggle("error", length > maxLength);

    // Update input styling
    input.classList.toggle(
      "warning",
      length > maxLength * 0.8 && length <= maxLength
    );
    input.classList.toggle("error", length > maxLength);
    input.classList.toggle("success", length > 0 && length <= maxLength * 0.8);
  }

  input.addEventListener("input", updateCounter);
  updateCounter(); // Initial update
}

/**
 * Variant toggle functionality - Updated for new structure
 */
function setupVariantToggle() {
  const variantToggle = document.getElementById("variantToggle");
  const simplePricing = document.getElementById("simplePricing");
  const variantConfig = document.getElementById("variantConfig");
  const saveDirectBtn = document.getElementById("saveDirectBtn");
  const continueBtn = document.getElementById("continueBtn");

  if (!variantToggle) return;

  // Initial state
  const hasVariants = variantToggle.checked;
  toggleSection(simplePricing, !hasVariants);
  toggleSection(variantConfig, hasVariants);

  variantToggle.addEventListener("change", function () {
    const hasVariants = this.checked;

    // Toggle sections with animation
    toggleSection(simplePricing, !hasVariants);
    toggleSection(variantConfig, hasVariants);

    // Toggle buttons
    if (saveDirectBtn) toggleSection(saveDirectBtn, !hasVariants);
    if (continueBtn) toggleSection(continueBtn, hasVariants);

    // Update form validation
    updateFormValidation(hasVariants);

    // Add visual feedback
    const pricingSection = document.querySelector(".pricing-section.active");
    if (pricingSection) {
      pricingSection.classList.remove("active");
    }

    if (!hasVariants && simplePricing) {
      simplePricing.classList.add("active");
    }
  });
}

function toggleSection(element, show) {
  if (!element) return;

  if (show) {
    element.style.display = "block";
    setTimeout(() => {
      element.style.opacity = "1";
      element.style.transform = "translateY(0)";
    }, 10);
  } else {
    element.style.opacity = "0";
    element.style.transform = "translateY(-10px)";
    setTimeout(() => {
      element.style.display = "none";
    }, 300);
  }
}

/**
 * Image upload functionality
 */
function setupImageUpload() {
  const imageInput = document.getElementById("imageInput");
  const imagePreview = document.getElementById("imagePreview");

  if (!imageInput || !imagePreview) return;

  imageInput.addEventListener("change", handleImageUpload);

  // Drag and drop functionality
  const uploadLabel = document.querySelector(".image-upload-label");
  if (uploadLabel) {
    uploadLabel.addEventListener("dragover", handleDragOver);
    uploadLabel.addEventListener("drop", handleDrop);
    uploadLabel.addEventListener("dragleave", handleDragLeave);
  }
}

function handleImageUpload() {
  const imageInput = document.getElementById("imageInput");
  const imagePreview = document.getElementById("imagePreview");
  const files = Array.from(imageInput.files);

  imagePreview.innerHTML = "";

  files.forEach((file, index) => {
    if (file.type.startsWith("image/")) {
      createImagePreview(file, index, imagePreview);
    }
  });

  // Update upload label
  updateUploadLabel(files.length);
}

function createImagePreview(file, index, container) {
  const reader = new FileReader();

  reader.onload = function (e) {
    const preview = document.createElement("div");
    preview.className = "image-preview-item";
    preview.innerHTML = `
            <img src="${e.target.result}" alt="Preview ${
      index + 1
    }" loading="lazy">
            <div class="image-actions">
                <button type="button" class="btn-remove" onclick="removeImage(${index})" title="Xóa ảnh">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            ${
              index === 0
                ? '<div class="primary-badge"><i class="fas fa-star"></i> Ảnh chính</div>'
                : ""
            }
        `;

    container.appendChild(preview);

    // Add animation
    setTimeout(() => {
      preview.style.opacity = "1";
      preview.style.transform = "scale(1)";
    }, 10);
  };

  reader.readAsDataURL(file);
}

function handleDragOver(e) {
  e.preventDefault();
  e.stopPropagation();
  this.classList.add("drag-over");
}

function handleDrop(e) {
  e.preventDefault();
  e.stopPropagation();
  this.classList.remove("drag-over");

  const files = Array.from(e.dataTransfer.files);
  const imageInput = document.getElementById("imageInput");

  // Filter only image files
  const imageFiles = files.filter((file) => file.type.startsWith("image/"));

  if (imageFiles.length > 0) {
    // Update input files
    const dt = new DataTransfer();
    imageFiles.forEach((file) => dt.items.add(file));
    imageInput.files = dt.files;

    // Trigger change event
    imageInput.dispatchEvent(new Event("change"));
  }
}

function handleDragLeave(e) {
  e.preventDefault();
  e.stopPropagation();
  this.classList.remove("drag-over");
}

function removeImage(index) {
  const imageInput = document.getElementById("imageInput");
  const files = Array.from(imageInput.files);

  // Remove file at index
  files.splice(index, 1);

  // Update input files
  const dt = new DataTransfer();
  files.forEach((file) => dt.items.add(file));
  imageInput.files = dt.files;

  // Re-render preview
  handleImageUpload();

  showToast("Đã xóa ảnh", "info");
}

function updateUploadLabel(fileCount) {
  const uploadLabel = document.querySelector(".image-upload-label");
  const uploadContent = uploadLabel?.querySelector(".upload-content h4");

  if (uploadContent) {
    if (fileCount > 0) {
      uploadContent.textContent = `Đã chọn ${fileCount} ảnh`;
    } else {
      uploadContent.textContent = "Kéo thả hoặc click để chọn ảnh";
    }
  }
}

/**
 * Price formatting
 */
function setupPriceFormatting() {
  const priceInputs = document.querySelectorAll(".price-input");

  priceInputs.forEach((input) => {
    input.addEventListener("input", formatPrice);
    input.addEventListener("blur", validatePrice);
  });
}

function formatPrice(e) {
  let value = e.target.value.replace(/\D/g, "");

  // Format with thousands separator
  value = value.replace(/\B(?=(\d{3})+(?!\d))/g, ",");

  e.target.value = value;
}

function validatePrice(e) {
  const value = parseFloat(e.target.value.replace(/,/g, ""));
  const input = e.target;

  input.classList.remove("error", "warning", "success");

  if (!value || value <= 0) {
    input.classList.add("error");
    showInputError(input, "Vui lòng nhập giá hợp lệ");
  } else if (value < 1000) {
    input.classList.add("warning");
    showInputWarning(input, "Giá thấp hơn 1,000₫");
  } else {
    input.classList.add("success");
    clearInputMessage(input);
  }
}

/**
 * Form validation
 */
function setupFormValidation() {
  const form = document.getElementById("productForm");
  if (!form) return;

  form.addEventListener("submit", handleFormSubmit);

  // Real-time validation
  const requiredInputs = form.querySelectorAll(
    "input[required], textarea[required]"
  );
  requiredInputs.forEach((input) => {
    input.addEventListener("blur", validateRequiredField);
    input.addEventListener("input", clearFieldError);
  });
}

function handleFormSubmit(e) {
  const form = e.target;
  const isValid = validateForm(form);

  if (!isValid) {
    e.preventDefault();
    showValidationSummary();
    return;
  }

  // Show loading state
  showLoadingState(form);
}

function validateForm(form) {
  let isValid = true;
  const errors = [];

  // Check required fields
  const requiredFields = form.querySelectorAll(
    "input[required], textarea[required]"
  );
  requiredFields.forEach((field) => {
    if (!field.value.trim()) {
      isValid = false;
      field.classList.add("error");
      errors.push(`${getFieldLabel(field)} là bắt buộc`);
    }
  });

  // Check shop selection
  const shopId = form.querySelector('input[name="shopId"]')?.value;
  if (!shopId) {
    isValid = false;
    errors.push("Vui lòng chọn cửa hàng");
  }

  // Check category selection
  const categories = form.querySelectorAll('input[name="categoryIds"]:checked');
  if (categories.length === 0) {
    isValid = false;
    errors.push("Vui lòng chọn ít nhất một danh mục");
  }

  // Check variant configuration
  const hasVariants = form.querySelector('input[name="hasVariants"]')?.checked;
  if (hasVariants) {
    const group1Name = form.querySelector('input[name="group1Name"]')?.value;
    const group1Values = form.querySelector(
      'input[name="group1Values"]'
    )?.value;

    if (!group1Name || !group1Values) {
      isValid = false;
      errors.push("Vui lòng cấu hình ít nhất một nhóm biến thể");
    }
  } else {
    const price = form.querySelector('input[name="price"]')?.value;
    if (!price || parseFloat(price.replace(/,/g, "")) <= 0) {
      isValid = false;
      errors.push("Vui lòng nhập giá sản phẩm");
    }
  }

  return isValid;
}

function validateRequiredField(e) {
  const field = e.target;
  if (!field.value.trim()) {
    field.classList.add("error");
    showInputError(field, `${getFieldLabel(field)} là bắt buộc`);
  } else {
    field.classList.remove("error");
    field.classList.add("success");
    clearInputMessage(field);
  }
}

function clearFieldError(e) {
  const field = e.target;
  if (field.value.trim()) {
    field.classList.remove("error");
  }
}

/**
 * Category selection
 */
function setupCategorySelection() {
  const categoryItems = document.querySelectorAll(".category-item");

  categoryItems.forEach((item) => {
    item.addEventListener("click", function () {
      const checkbox = this.querySelector(".category-checkbox");
      const card = this.querySelector(".category-card");

      checkbox.checked = !checkbox.checked;

      if (checkbox.checked) {
        card.classList.add("selected");
        animateSelection(card);
      } else {
        card.classList.remove("selected");
      }
    });
  });
}

function animateSelection(element) {
  element.style.transform = "scale(0.95)";
  setTimeout(() => {
    element.style.transform = "scale(1)";
  }, 150);
}

/**
 * Shop selection
 */
function setupShopSelection() {
  const shopSelect = document.querySelector('select[name="shopId"]');
  if (!shopSelect) return;

  shopSelect.addEventListener("change", function () {
    if (this.value) {
      this.classList.add("success");
      showToast("Đã chọn cửa hàng", "success");
    }
  });
}

/**
 * Utility functions
 */
function getFieldLabel(field) {
  const label = field.closest(".form-group")?.querySelector(".form-label");
  return label ? label.textContent.replace("*", "").trim() : "Trường này";
}

function showInputError(input, message) {
  clearInputMessage(input);
  const errorDiv = document.createElement("div");
  errorDiv.className = "field-error";
  errorDiv.innerHTML = `<i class="fas fa-exclamation-circle"></i> ${message}`;
  input.parentElement.appendChild(errorDiv);
}

function showInputWarning(input, message) {
  clearInputMessage(input);
  const warningDiv = document.createElement("div");
  warningDiv.className = "field-warning";
  warningDiv.innerHTML = `<i class="fas fa-exclamation-triangle"></i> ${message}`;
  input.parentElement.appendChild(warningDiv);
}

function clearInputMessage(input) {
  const existing = input.parentElement.querySelector(
    ".field-error, .field-warning"
  );
  if (existing) {
    existing.remove();
  }
}

function showValidationSummary() {
  showToast("Vui lòng kiểm tra và sửa các lỗi trong form", "error");

  // Scroll to first error
  const firstError = document.querySelector(".error");
  if (firstError) {
    firstError.scrollIntoView({ behavior: "smooth", block: "center" });
    firstError.focus();
  }
}

function showLoadingState(form) {
  const submitBtn = form.querySelector('button[type="submit"]');
  if (submitBtn) {
    const originalText = submitBtn.innerHTML;
    submitBtn.innerHTML =
      '<i class="fas fa-spinner fa-spin"></i> Đang xử lý...';
    submitBtn.disabled = true;

    // Store original state for potential restoration
    submitBtn.dataset.originalText = originalText;
  }
}

function updateFormValidation(hasVariants) {
  const priceInput = document.querySelector('input[name="price"]');
  const variantInputs = document.querySelectorAll('input[name^="group"]');

  if (hasVariants) {
    priceInput?.removeAttribute("required");
    variantInputs.forEach((input) => input.setAttribute("required", ""));
  } else {
    priceInput?.setAttribute("required", "");
    variantInputs.forEach((input) => input.removeAttribute("required"));
  }
}

/**
 * Toast notification system
 */
function showToast(message, type = "info", duration = 3000) {
  const toast = document.createElement("div");
  toast.className = `toast toast-${type}`;

  const icon = getToastIcon(type);
  toast.innerHTML = `
        <div class="toast-content">
            <i class="fas fa-${icon}"></i>
            <span>${message}</span>
        </div>
    `;

  document.body.appendChild(toast);

  // Trigger animation
  setTimeout(() => toast.classList.add("show"), 100);

  // Remove toast
  setTimeout(() => {
    toast.classList.remove("show");
    setTimeout(() => {
      if (toast.parentElement) {
        toast.parentElement.removeChild(toast);
      }
    }, 300);
  }, duration);
}

function getToastIcon(type) {
  const icons = {
    success: "check-circle",
    error: "exclamation-circle",
    warning: "exclamation-triangle",
    info: "info-circle",
  };
  return icons[type] || "info-circle";
}

/**
 * Enhanced interactions
 */
document.addEventListener("DOMContentLoaded", function () {
  // Add loading animations
  const cards = document.querySelectorAll(".form-card");
  cards.forEach((card, index) => {
    card.style.animationDelay = `${index * 0.1}s`;
  });

  // Initialize tooltips for buttons
  const tooltipElements = document.querySelectorAll("[title]");
  tooltipElements.forEach((element) => {
    element.addEventListener("mouseenter", showTooltip);
    element.addEventListener("mouseleave", hideTooltip);
  });
});

function showTooltip(e) {
  const title = e.target.getAttribute("title");
  if (!title) return;

  const tooltip = document.createElement("div");
  tooltip.className = "custom-tooltip";
  tooltip.textContent = title;
  document.body.appendChild(tooltip);

  const rect = e.target.getBoundingClientRect();
  tooltip.style.left =
    rect.left + rect.width / 2 - tooltip.offsetWidth / 2 + "px";
  tooltip.style.top = rect.top - tooltip.offsetHeight - 5 + "px";

  e.target.removeAttribute("title");
  e.target.dataset.originalTitle = title;
}

function hideTooltip(e) {
  const tooltip = document.querySelector(".custom-tooltip");
  if (tooltip) {
    tooltip.remove();
  }

  const originalTitle = e.target.dataset.originalTitle;
  if (originalTitle) {
    e.target.setAttribute("title", originalTitle);
    delete e.target.dataset.originalTitle;
  }
}
