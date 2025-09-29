/**
 * Product Pricing & Variants JavaScript
 * Enhanced UX/UI for pricing section
 */
class ProductPricing {
  constructor() {
    this.init();
  }

  init() {
    this.bindEvents();
    this.initializeComponents();
  }

  bindEvents() {
    // Variant toggle
    const variantToggle = document.getElementById("variantToggle");
    if (variantToggle) {
      variantToggle.addEventListener(
        "change",
        this.handleVariantToggle.bind(this)
      );
    }

    // Price input events
    const priceInput = document.querySelector(".price-input");
    if (priceInput) {
      priceInput.addEventListener("input", this.handlePriceInput.bind(this));
      priceInput.addEventListener("blur", this.validatePrice.bind(this));
      priceInput.addEventListener("focus", this.handlePriceFocus.bind(this));
    }

    // Price suggestions
    document.querySelectorAll(".price-suggestion").forEach((btn) => {
      btn.addEventListener("click", this.handlePriceSuggestion.bind(this));
    });

    // Suggestion buttons for variant names
    document.querySelectorAll(".suggestion-btn").forEach((btn) => {
      btn.addEventListener("click", this.handleSuggestionClick.bind(this));
    });

    // Variant input events
    document.querySelectorAll(".variant-name-input").forEach((input) => {
      input.addEventListener("input", this.handleVariantNameInput.bind(this));
    });

    document.querySelectorAll(".variant-values-input").forEach((input) => {
      input.addEventListener("input", this.handleVariantValuesInput.bind(this));
    });
  }

  initializeComponents() {
    this.updatePricingSummary();
    this.formatPriceInput();
  }

  handleVariantToggle(event) {
    const isChecked = event.target.checked;
    const simplePricing = document.getElementById("simplePricing");
    const variantConfig = document.getElementById("variantConfig");

    if (isChecked) {
      // Show variant configuration
      simplePricing.style.display = "none";
      variantConfig.style.display = "block";
      this.animateToggle(variantConfig, true);
    } else {
      // Show simple pricing
      variantConfig.style.display = "none";
      simplePricing.style.display = "block";
      this.animateToggle(simplePricing, true);
    }

    this.updatePricingSummary();
    this.showToast(
      isChecked
        ? "Chế độ biến thể đã được bật"
        : "Chế độ sản phẩm đơn giản đã được bật",
      "info"
    );
  }

  animateToggle(element, show) {
    if (show) {
      element.style.opacity = "0";
      element.style.transform = "translateY(10px)";

      setTimeout(() => {
        element.style.transition = "all 0.3s ease";
        element.style.opacity = "1";
        element.style.transform = "translateY(0)";
      }, 50);
    }
  }

  handlePriceInput(event) {
    const input = event.target;
    let value = input.value;

    // Remove non-numeric characters except for decimal point
    value = value.replace(/[^\d]/g, "");

    // Format with thousands separator
    if (value) {
      const numericValue = parseInt(value);
      input.value = numericValue.toLocaleString("vi-VN");
    }

    this.validatePrice(event);
    this.updatePricingSummary();
  }

  handlePriceFocus(event) {
    const input = event.target;
    const wrapper = input.closest(".price-input-wrapper");
    wrapper.classList.add("focused");

    // Remove formatting for easier editing
    const value = input.value.replace(/[^\d]/g, "");
    if (value) {
      input.value = value;
    }
  }

  validatePrice(event) {
    const input = event.target;
    const value = parseInt(input.value.replace(/[^\d]/g, "")) || 0;
    const messageElement = input
      .closest(".price-input-group")
      .querySelector(".price-validation-message");
    const wrapper = input.closest(".price-input-wrapper");

    wrapper.classList.remove("focused");

    // Format the final value
    if (value > 0) {
      input.value = value.toLocaleString("vi-VN");
    }

    // Validation logic
    if (value <= 0) {
      this.showValidationMessage(
        messageElement,
        "Vui lòng nhập giá hợp lệ",
        "error"
      );
      wrapper.classList.add("error");
    } else if (value < 1000) {
      this.showValidationMessage(
        messageElement,
        "Giá nên từ 1,000 VNĐ trở lên",
        "error"
      );
      wrapper.classList.add("error");
    } else if (value > 999999999) {
      this.showValidationMessage(
        messageElement,
        "Giá không được vượt quá 999,999,999 VNĐ",
        "error"
      );
      wrapper.classList.add("error");
    } else {
      this.showValidationMessage(messageElement, "Giá hợp lệ ✓", "success");
      wrapper.classList.remove("error");
    }
  }

  showValidationMessage(element, message, type) {
    if (element) {
      element.textContent = message;
      element.className = `price-validation-message ${type}`;
    }
  }

  handlePriceSuggestion(event) {
    const button = event.target;
    const price = parseInt(button.dataset.price);
    const priceInput = document.querySelector(".price-input");

    if (priceInput) {
      priceInput.value = price.toLocaleString("vi-VN");
      priceInput.focus();

      // Trigger validation
      this.validatePrice({ target: priceInput });
      this.updatePricingSummary();

      // Visual feedback
      button.style.transform = "scale(0.95)";
      setTimeout(() => {
        button.style.transform = "";
      }, 150);
    }
  }

  handleSuggestionClick(event) {
    const button = event.target;
    const value = button.dataset.value;
    const input = button.closest(".form-group").querySelector("input");

    if (input) {
      input.value = value;
      input.focus();

      // Trigger input event for further processing
      input.dispatchEvent(new Event("input", { bubbles: true }));

      // Visual feedback
      button.style.background = "var(--seller-primary)";
      button.style.color = "white";
      setTimeout(() => {
        button.style.background = "";
        button.style.color = "";
      }, 1000);
    }
  }

  handleVariantNameInput(event) {
    const input = event.target;
    const value = input.value.trim();

    // Update character count or other validation
    this.updateVariantPreview();
  }

  handleVariantValuesInput(event) {
    const input = event.target;
    const value = input.value.trim();
    const countElement = input
      .closest(".values-input-container")
      .querySelector(".values-count .count");
    const previewElement = input
      .closest(".form-group")
      .querySelector(".values-preview");

    // Parse values (comma-separated)
    const values = value
      .split(",")
      .map((v) => v.trim())
      .filter((v) => v.length > 0);

    // Update count
    if (countElement) {
      countElement.textContent = values.length;
    }

    // Update preview
    if (previewElement) {
      previewElement.innerHTML = "";
      values.forEach((val) => {
        const tag = document.createElement("span");
        tag.className = "value-tag";
        tag.innerHTML = `
                    ${val}
                    <span class="remove-tag" onclick="this.parentElement.remove()">×</span>
                `;
        previewElement.appendChild(tag);
      });
    }

    this.updateVariantPreview();
  }

  updateVariantPreview() {
    const group1Name = document
      .querySelector('input[name="group1Name"]')
      ?.value.trim();
    const group1Values = document
      .querySelector('input[name="group1Values"]')
      ?.value.trim();
    const group2Name = document
      .querySelector('input[name="group2Name"]')
      ?.value.trim();
    const group2Values = document
      .querySelector('input[name="group2Values"]')
      ?.value.trim();

    const previewContainer = document.querySelector(
      ".variants-preview-container"
    );
    const placeholder = previewContainer.querySelector(".preview-placeholder");
    const grid = previewContainer.querySelector(".variants-grid");
    const countElement = document.querySelector(".variant-count");

    if (group1Name && group1Values) {
      const values1 = group1Values
        .split(",")
        .map((v) => v.trim())
        .filter((v) => v.length > 0);
      let variants = [];

      if (group2Name && group2Values) {
        const values2 = group2Values
          .split(",")
          .map((v) => v.trim())
          .filter((v) => v.length > 0);
        // Create combinations
        values1.forEach((v1) => {
          values2.forEach((v2) => {
            variants.push(`${v1} / ${v2}`);
          });
        });
      } else {
        variants = values1;
      }

      // Show grid, hide placeholder
      placeholder.style.display = "none";
      grid.style.display = "grid";

      // Update grid
      grid.innerHTML = "";
      variants.forEach((variant) => {
        const item = document.createElement("div");
        item.className = "variant-preview-item";
        item.textContent = variant;
        grid.appendChild(item);
      });

      // Update count
      if (countElement) {
        countElement.textContent = variants.length;
      }
    } else {
      // Show placeholder, hide grid
      placeholder.style.display = "block";
      grid.style.display = "none";

      if (countElement) {
        countElement.textContent = "0";
      }
    }

    this.updatePricingSummary();
  }

  updatePricingSummary() {
    const hasVariants = document.getElementById("variantToggle")?.checked;
    const productType = document.getElementById("productType");
    const simplePricingSummary = document.getElementById(
      "simplePricingSummary"
    );
    const variantPricingSummary = document.getElementById(
      "variantPricingSummary"
    );
    const simplePrice = document.getElementById("simplePrice");
    const variantCount = document.getElementById("variantCount");

    if (hasVariants) {
      // Variant mode
      if (productType) productType.textContent = "Sản phẩm có biến thể";
      if (simplePricingSummary) simplePricingSummary.style.display = "none";
      if (variantPricingSummary) variantPricingSummary.style.display = "block";

      // Update variant count
      const count =
        document.querySelector(".variant-count")?.textContent || "0";
      if (variantCount) variantCount.textContent = count;
    } else {
      // Simple mode
      if (productType) productType.textContent = "Sản phẩm đơn giản";
      if (simplePricingSummary) simplePricingSummary.style.display = "block";
      if (variantPricingSummary) variantPricingSummary.style.display = "none";

      // Update simple price
      const priceInput = document.querySelector(".price-input");
      const price = priceInput?.value || "Chưa nhập";
      if (simplePrice) {
        simplePrice.textContent =
          price !== "Chưa nhập" ? `${price} VNĐ` : price;
      }
    }
  }

  formatPriceInput() {
    const priceInput = document.querySelector(".price-input");
    if (priceInput && priceInput.value) {
      const value = parseInt(priceInput.value.replace(/[^\d]/g, ""));
      if (value > 0) {
        priceInput.value = value.toLocaleString("vi-VN");
      }
    }
  }

  showToast(message, type = "info") {
    // Create toast notification
    const toast = document.createElement("div");
    toast.className = `toast toast-${type}`;
    toast.innerHTML = `
            <div class="toast-content">
                <i class="fas fa-${
                  type === "success"
                    ? "check-circle"
                    : type === "error"
                    ? "exclamation-circle"
                    : "info-circle"
                }"></i>
                <span>${message}</span>
            </div>
        `;

    // Style the toast
    Object.assign(toast.style, {
      position: "fixed",
      top: "20px",
      right: "20px",
      background:
        type === "success"
          ? "#10b981"
          : type === "error"
          ? "#ef4444"
          : "#3b82f6",
      color: "white",
      padding: "12px 20px",
      borderRadius: "8px",
      boxShadow: "0 4px 12px rgba(0,0,0,0.15)",
      zIndex: "10000",
      fontSize: "14px",
      fontWeight: "500",
      opacity: "0",
      transform: "translateX(100%)",
      transition: "all 0.3s ease",
    });

    document.body.appendChild(toast);

    // Animate in
    setTimeout(() => {
      toast.style.opacity = "1";
      toast.style.transform = "translateX(0)";
    }, 100);

    // Remove after 3 seconds
    setTimeout(() => {
      toast.style.opacity = "0";
      toast.style.transform = "translateX(100%)";
      setTimeout(() => {
        if (toast.parentNode) {
          toast.parentNode.removeChild(toast);
        }
      }, 300);
    }, 3000);
  }
}

// Auto-save functionality
class PricingAutoSave {
  constructor() {
    this.saveKey = "product_pricing_draft";
    this.saveTimeout = null;
    this.init();
  }

  init() {
    this.loadDraft();
    this.bindAutoSave();
  }

  bindAutoSave() {
    const inputs = document.querySelectorAll(
      ".price-input, .variant-name-input, .variant-values-input, #variantToggle"
    );
    inputs.forEach((input) => {
      input.addEventListener("input", () => {
        clearTimeout(this.saveTimeout);
        this.saveTimeout = setTimeout(() => {
          this.saveDraft();
        }, 1000); // Save after 1 second of inactivity
      });
    });
  }

  saveDraft() {
    const data = {
      hasVariants: document.getElementById("variantToggle")?.checked || false,
      price: document.querySelector(".price-input")?.value || "",
      group1Name:
        document.querySelector('input[name="group1Name"]')?.value || "",
      group1Values:
        document.querySelector('input[name="group1Values"]')?.value || "",
      group2Name:
        document.querySelector('input[name="group2Name"]')?.value || "",
      group2Values:
        document.querySelector('input[name="group2Values"]')?.value || "",
      timestamp: Date.now(),
    };

    try {
      localStorage.setItem(this.saveKey, JSON.stringify(data));
      console.log("Pricing draft saved");
    } catch (e) {
      console.warn("Could not save pricing draft:", e);
    }
  }

  loadDraft() {
    try {
      const saved = localStorage.getItem(this.saveKey);
      if (saved) {
        const data = JSON.parse(saved);

        // Only load if saved within last 24 hours
        if (Date.now() - data.timestamp < 24 * 60 * 60 * 1000) {
          this.restoreData(data);
        } else {
          this.clearDraft();
        }
      }
    } catch (e) {
      console.warn("Could not load pricing draft:", e);
    }
  }

  restoreData(data) {
    if (data.hasVariants !== undefined) {
      const toggle = document.getElementById("variantToggle");
      if (toggle) toggle.checked = data.hasVariants;
    }

    if (data.price) {
      const priceInput = document.querySelector(".price-input");
      if (priceInput) priceInput.value = data.price;
    }

    if (data.group1Name) {
      const input = document.querySelector('input[name="group1Name"]');
      if (input) input.value = data.group1Name;
    }

    if (data.group1Values) {
      const input = document.querySelector('input[name="group1Values"]');
      if (input) input.value = data.group1Values;
    }

    if (data.group2Name) {
      const input = document.querySelector('input[name="group2Name"]');
      if (input) input.value = data.group2Name;
    }

    if (data.group2Values) {
      const input = document.querySelector('input[name="group2Values"]');
      if (input) input.value = data.group2Values;
    }
  }

  clearDraft() {
    try {
      localStorage.removeItem(this.saveKey);
    } catch (e) {
      console.warn("Could not clear pricing draft:", e);
    }
  }
}

// Initialize when DOM is ready
document.addEventListener("DOMContentLoaded", function () {
  new ProductPricing();
  new PricingAutoSave();

  // Keyboard shortcuts
  document.addEventListener("keydown", function (e) {
    // Ctrl+S to save (prevent default browser save)
    if (e.ctrlKey && e.key === "s") {
      e.preventDefault();
      // Trigger form validation or save
      console.log("Save shortcut triggered");
    }

    // Escape to clear current input focus
    if (e.key === "Escape") {
      document.activeElement?.blur();
    }
  });
});
