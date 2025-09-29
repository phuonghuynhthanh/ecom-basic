/**
 * Product Variants JavaScript
 * Enhanced UX/UI interactions for product variants creation
 */

document.addEventListener("DOMContentLoaded", function () {
  initializeProductVariants();
});

function initializeProductVariants() {
  setupPriceFormatting();
  setupImageUpload();
  setupVariantActions();
  setupFormValidation();
  setupBulkActions();
  setupNavigationButtons();
  updateValidationSummary();
}

/**
 * Price formatting and validation
 */
function setupPriceFormatting() {
  const priceInputs = document.querySelectorAll(".price-input");

  priceInputs.forEach((input) => {
    // Format price on input
    input.addEventListener("input", function () {
      let value = this.value.replace(/\D/g, "");
      this.value = value.replace(/\B(?=(\d{3})+(?!\d))/g, ",");
    });

    // Validate price on blur
    input.addEventListener("blur", function () {
      validatePrice(this);
      updateValidationSummary();
    });

    // Real-time validation on input
    input.addEventListener("input", function () {
      debounce(() => {
        validatePrice(this);
        updateValidationSummary();
      }, 500)();
    });
  });
}

/**
 * Image upload functionality
 */
function setupImageUpload() {
  const imageInputs = document.querySelectorAll(".variant-image-input");

  imageInputs.forEach((input, index) => {
    input.addEventListener("change", function () {
      handleVariantImageUpload(this, index);
    });
  });
}

function handleVariantImageUpload(input, index) {
  const preview = document.getElementById(`preview${index}`);
  const file = input.files[0];

  if (!file) return;

  if (!file.type.startsWith("image/")) {
    showToast("Vui lòng chọn file hình ảnh hợp lệ", "error");
    input.value = "";
    return;
  }

  if (file.size > 5 * 1024 * 1024) {
    // 5MB limit
    showToast("Kích thước file không được vượt quá 5MB", "error");
    input.value = "";
    return;
  }

  const reader = new FileReader();
  reader.onload = function (e) {
    preview.innerHTML = `
            <img src="${e.target.result}" alt="Preview" loading="lazy">
            <button type="button" class="remove-image" data-index="${index}" title="Xóa ảnh">
                <i class="fas fa-times"></i>
            </button>
            <div class="image-overlay">
                <i class="fas fa-eye" title="Xem ảnh"></i>
            </div>
        `;
    preview.style.display = "block";

    // Add event listener for remove button
    const removeBtn = preview.querySelector(".remove-image");
    removeBtn.addEventListener("click", function () {
      removeVariantImage(index);
    });

    // Add event listener for image preview
    const img = preview.querySelector("img");
    img.addEventListener("click", function () {
      showImageModal(e.target.result);
    });
  };

  reader.readAsDataURL(file);
}

/**
 * Variant action buttons
 */
function setupVariantActions() {
  // Copy price buttons
  document.querySelectorAll(".copy-price-btn").forEach((button) => {
    button.addEventListener("click", function () {
      const index = parseInt(this.getAttribute("data-index"));
      copyFromPrevious(index);
    });
  });

  // Clear variant buttons
  document.querySelectorAll(".clear-variant-btn").forEach((button) => {
    button.addEventListener("click", function () {
      const index = parseInt(this.getAttribute("data-index"));
      clearVariant(index);
    });
  });
}

/**
 * Bulk actions
 */
function setupBulkActions() {
  const bulkPriceInput = document.getElementById("bulkPrice");
  if (bulkPriceInput) {
    bulkPriceInput.addEventListener("input", function () {
      let value = this.value.replace(/\D/g, "");
      this.value = value.replace(/\B(?=(\d{3})+(?!\d))/g, ",");
    });
  }

  // Apply bulk price button
  const applyBulkBtn = document.querySelector(".apply-bulk-price-btn");
  if (applyBulkBtn) {
    applyBulkBtn.addEventListener("click", applyBulkPrice);
  }

  // Fill prices button (same as apply bulk)
  const fillPricesBtn = document.querySelector(".fill-prices-btn");
  if (fillPricesBtn) {
    fillPricesBtn.addEventListener("click", function () {
      const bulkPriceInput = document.getElementById("bulkPrice");
      if (bulkPriceInput && !bulkPriceInput.value) {
        bulkPriceInput.focus();
        showToast(
          'Vui lòng nhập giá vào ô "Áp dụng giá cho tất cả" trước',
          "info"
        );
      } else {
        applyBulkPrice();
      }
    });
  }
}

/**
 * Navigation buttons
 */
function setupNavigationButtons() {
  // Back button
  const backBtn = document.querySelector(".back-btn");
  if (backBtn) {
    backBtn.addEventListener("click", function () {
      if (
        confirm("Bạn có chắc chắn muốn quay lại? Dữ liệu chưa lưu sẽ bị mất.")
      ) {
        history.back();
      }
    });
  }

  // Save draft button
  const saveDraftBtn = document.querySelector(".save-draft-btn");
  if (saveDraftBtn) {
    saveDraftBtn.addEventListener("click", saveDraft);
  }
}

/**
 * Form validation
 */
function setupFormValidation() {
  const form = document.getElementById("variantsForm");
  if (!form) return;

  form.addEventListener("submit", function (e) {
    if (!validateForm()) {
      e.preventDefault();
      showValidationErrors();
    } else {
      showLoadingOverlay();
    }
  });
}

/**
 * Bulk price application
 */
function applyBulkPrice() {
  const bulkPrice = document.getElementById("bulkPrice").value;
  if (!bulkPrice || bulkPrice.trim() === "") {
    showToast("Vui lòng nhập giá để áp dụng hàng loạt", "warning");
    document.getElementById("bulkPrice").focus();
    return;
  }

  const priceValue = parseFloat(bulkPrice.replace(/,/g, ""));
  if (priceValue <= 0) {
    showToast("Giá phải lớn hơn 0", "error");
    return;
  }

  let updatedCount = 0;
  document.querySelectorAll(".variant-price-input").forEach((input) => {
    input.value = bulkPrice;
    input.dispatchEvent(new Event("input"));
    validatePrice(input);
    updatedCount++;
  });

  updateValidationSummary();
  showToast(`Đã áp dụng giá cho ${updatedCount} biến thể`, "success");

  // Clear bulk price input
  document.getElementById("bulkPrice").value = "";
}

/**
 * Copy price from previous variant
 */
function copyFromPrevious(index) {
  if (index === 0) {
    showToast("Không có biến thể trước đó để sao chép", "warning");
    return;
  }

  const prevRow = document.querySelector(`[data-index="${index - 1}"]`);
  const currentRow = document.querySelector(`[data-index="${index}"]`);

  if (!prevRow || !currentRow) {
    showToast("Không tìm thấy biến thể để sao chép", "error");
    return;
  }

  const prevPrice = prevRow.querySelector(".variant-price-input").value;
  const currentInput = currentRow.querySelector(".variant-price-input");

  if (!prevPrice || prevPrice.trim() === "") {
    showToast("Biến thể trước chưa có giá để sao chép", "warning");
    return;
  }

  currentInput.value = prevPrice;
  currentInput.dispatchEvent(new Event("input"));
  validatePrice(currentInput);
  updateValidationSummary();

  // Focus on the updated input
  currentInput.focus();
  currentInput.select();

  showToast("Đã sao chép giá từ biến thể trước", "success");
}

/**
 * Clear variant data
 */
function clearVariant(index) {
  const row = document.querySelector(`[data-index="${index}"]`);
  if (!row) return;

  const priceInput = row.querySelector(".variant-price-input");
  const imageInput = row.querySelector(".variant-image-input");
  const preview = row.querySelector(".image-preview");

  // Confirm before clearing if there's data
  const hasPrice = priceInput.value.trim() !== "";
  const hasImage = imageInput.files.length > 0;

  if (hasPrice || hasImage) {
    if (!confirm("Bạn có chắc chắn muốn xóa dữ liệu của biến thể này?")) {
      return;
    }
  }

  // Clear data
  priceInput.value = "";
  imageInput.value = "";
  preview.innerHTML = "";
  preview.style.display = "none";

  // Remove validation classes
  priceInput.classList.remove("error", "warning", "success");

  validatePrice(priceInput);
  updateValidationSummary();

  showToast("Đã xóa dữ liệu biến thể", "info");
}

/**
 * Remove variant image
 */
function removeVariantImage(index) {
  const input = document.querySelector(`#variantImage${index}`);
  const preview = document.querySelector(`#preview${index}`);

  if (!input || !preview) return;

  input.value = "";
  preview.innerHTML = "";
  preview.style.display = "none";

  showToast("Đã xóa ảnh biến thể", "info");
}

/**
 * Price validation
 */
function validatePrice(input) {
  const value = parseFloat(input.value.replace(/,/g, ""));
  const validation = input
    .closest(".table-cell")
    .querySelector(".price-validation");

  // Clear previous classes
  input.classList.remove("error", "warning", "success");

  if (!validation) return;

  if (!input.value.trim() || !value || value <= 0) {
    validation.innerHTML =
      '<i class="fas fa-exclamation-triangle"></i> Vui lòng nhập giá hợp lệ';
    validation.className = "price-validation error";
    input.classList.add("error");
  } else if (value < 1000) {
    validation.innerHTML =
      '<i class="fas fa-info-circle"></i> Giá thấp hơn 1,000₫';
    validation.className = "price-validation warning";
    input.classList.add("warning");
  } else if (value > 100000000) {
    // 100 million VND
    validation.innerHTML =
      '<i class="fas fa-exclamation-triangle"></i> Giá quá cao (>100,000,000₫)';
    validation.className = "price-validation warning";
    input.classList.add("warning");
  } else {
    validation.innerHTML = '<i class="fas fa-check-circle"></i> Giá hợp lệ';
    validation.className = "price-validation success";
    input.classList.add("success");
  }
}

/**
 * Update validation summary
 */
function updateValidationSummary() {
  const totalVariants = document.querySelectorAll(
    ".variant-price-input"
  ).length;
  const configuredVariants = document.querySelectorAll(
    ".variant-price-input.success"
  ).length;
  const warningVariants = document.querySelectorAll(
    ".variant-price-input.warning"
  ).length;

  const configuredCount = document.getElementById("configuredCount");
  if (configuredCount) {
    configuredCount.textContent = configuredVariants;
  }

  const summary = document.getElementById("validationSummary");
  if (summary) {
    summary.classList.remove("all-configured", "has-warnings");

    if (configuredVariants === totalVariants && warningVariants === 0) {
      summary.classList.add("all-configured");
    } else if (warningVariants > 0) {
      summary.classList.add("has-warnings");
    }
  }

  // Update submit button state
  const submitBtn = document.getElementById("submitBtn");
  if (submitBtn) {
    const canSubmit = configuredVariants + warningVariants === totalVariants;
    submitBtn.disabled = !canSubmit;

    if (canSubmit) {
      submitBtn.classList.remove("btn-disabled");
    } else {
      submitBtn.classList.add("btn-disabled");
    }
  }
}

/**
 * Form validation
 */
function validateForm() {
  const priceInputs = document.querySelectorAll(".variant-price-input");
  let isValid = true;
  let errorCount = 0;

  priceInputs.forEach((input) => {
    const value = parseFloat(input.value.replace(/,/g, ""));
    if (!input.value.trim() || !value || value <= 0) {
      isValid = false;
      errorCount++;
      input.classList.add("error");
    }
  });

  if (!isValid) {
    showToast(`Còn ${errorCount} biến thể chưa có giá hợp lệ`, "error");
  }

  return isValid;
}

/**
 * Show validation errors
 */
function showValidationErrors() {
  // Scroll to first invalid input
  const firstInvalid = document.querySelector(
    ".variant-price-input.error, .variant-price-input:not(.success):not(.warning)"
  );
  if (firstInvalid) {
    firstInvalid.scrollIntoView({ behavior: "smooth", block: "center" });
    setTimeout(() => {
      firstInvalid.focus();
    }, 500);
  }
}

/**
 * Show loading overlay
 */
function showLoadingOverlay() {
  const overlay = document.getElementById("loadingOverlay");
  if (overlay) {
    overlay.style.display = "flex";
  }
}

/**
 * Save draft functionality
 */
function saveDraft() {
  const form = document.getElementById("variantsForm");
  if (!form) return;

  // Collect form data
  const formData = new FormData(form);
  const draftData = {};

  for (let [key, value] of formData.entries()) {
    if (draftData[key]) {
      if (Array.isArray(draftData[key])) {
        draftData[key].push(value);
      } else {
        draftData[key] = [draftData[key], value];
      }
    } else {
      draftData[key] = value;
    }
  }

  // Save to localStorage
  localStorage.setItem("productVariantsDraft", JSON.stringify(draftData));
  localStorage.setItem("productVariantsDraftTime", new Date().toISOString());

  showToast("Đã lưu nháp thành công", "success");
}

/**
 * Load draft functionality
 */
function loadDraft() {
  const draftData = localStorage.getItem("productVariantsDraft");
  if (!draftData) {
    showToast("Không có dữ liệu nháp nào", "info");
    return;
  }

  try {
    const data = JSON.parse(draftData);
    const draftTime = localStorage.getItem("productVariantsDraftTime");

    if (
      confirm(
        `Tìm thấy dữ liệu nháp từ ${new Date(
          draftTime
        ).toLocaleString()}. Bạn có muốn khôi phục không?`
      )
    ) {
      // Restore price data
      const priceInputs = document.querySelectorAll(".variant-price-input");
      const prices = Array.isArray(data.v_price)
        ? data.v_price
        : [data.v_price];

      priceInputs.forEach((input, index) => {
        if (prices[index]) {
          input.value = prices[index];
          input.dispatchEvent(new Event("input"));
          validatePrice(input);
        }
      });

      updateValidationSummary();
      showToast("Đã khôi phục dữ liệu nháp", "success");
    }
  } catch (error) {
    showToast("Lỗi khi khôi phục dữ liệu nháp", "error");
    console.error("Draft restoration error:", error);
  }
}

/**
 * Image modal
 */
function showImageModal(imageSrc) {
  const modal = document.createElement("div");
  modal.className = "image-modal";
  modal.innerHTML = `
        <div class="image-modal-content">
            <button class="image-modal-close">&times;</button>
            <img src="${imageSrc}" alt="Preview" />
        </div>
    `;

  document.body.appendChild(modal);

  // Close modal events
  modal.addEventListener("click", function (e) {
    if (
      e.target === modal ||
      e.target.classList.contains("image-modal-close")
    ) {
      document.body.removeChild(modal);
    }
  });

  // ESC key to close
  document.addEventListener("keydown", function escHandler(e) {
    if (e.key === "Escape") {
      if (document.body.contains(modal)) {
        document.body.removeChild(modal);
      }
      document.removeEventListener("keydown", escHandler);
    }
  });
}

/**
 * Utility functions
 */
function debounce(func, wait) {
  let timeout;
  return function executedFunction(...args) {
    const later = () => {
      clearTimeout(timeout);
      func(...args);
    };
    clearTimeout(timeout);
    timeout = setTimeout(later, wait);
  };
}

/**
 * Toast notification system
 */
function showToast(message, type = "info", duration = 3000) {
  // Remove existing toasts
  const existingToasts = document.querySelectorAll(".toast");
  existingToasts.forEach((toast) => {
    if (toast.parentElement) {
      toast.parentElement.removeChild(toast);
    }
  });

  const toast = document.createElement("div");
  toast.className = `toast toast-${type}`;

  const icon = getToastIcon(type);
  toast.innerHTML = `
        <div class="toast-content">
            <i class="fas fa-${icon}"></i>
            <span>${message}</span>
            <button type="button" class="toast-close" onclick="this.parentElement.parentElement.remove()">
                <i class="fas fa-times"></i>
            </button>
        </div>
    `;

  document.body.appendChild(toast);

  // Trigger animation
  setTimeout(() => toast.classList.add("show"), 100);

  // Auto remove toast
  if (duration > 0) {
    setTimeout(() => {
      toast.classList.remove("show");
      setTimeout(() => {
        if (toast.parentElement) {
          toast.parentElement.removeChild(toast);
        }
      }, 300);
    }, duration);
  }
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
 * Keyboard shortcuts
 */
document.addEventListener("keydown", function (e) {
  // Ctrl/Cmd + S to save draft
  if ((e.ctrlKey || e.metaKey) && e.key === "s") {
    e.preventDefault();
    saveDraft();
  }

  // Ctrl/Cmd + Enter to submit form
  if ((e.ctrlKey || e.metaKey) && e.key === "Enter") {
    e.preventDefault();
    const submitBtn = document.getElementById("submitBtn");
    if (submitBtn && !submitBtn.disabled) {
      submitBtn.click();
    }
  }
});

/**
 * Auto-save functionality
 */
let autoSaveInterval;
function startAutoSave() {
  autoSaveInterval = setInterval(() => {
    const priceInputs = document.querySelectorAll(".variant-price-input");
    const hasData = Array.from(priceInputs).some(
      (input) => input.value.trim() !== ""
    );

    if (hasData) {
      saveDraft();
    }
  }, 30000); // Auto-save every 30 seconds
}

// Start auto-save on page load
document.addEventListener("DOMContentLoaded", function () {
  setTimeout(startAutoSave, 5000); // Start after 5 seconds
});

// Clear auto-save on page unload
window.addEventListener("beforeunload", function () {
  if (autoSaveInterval) {
    clearInterval(autoSaveInterval);
  }
});
