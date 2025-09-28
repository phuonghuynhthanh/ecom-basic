// src/main/java/fpt/group3/swp/controller/seller/SellerProductController.java
package fpt.group3.swp.controller.seller;

import fpt.group3.swp.domain.Shop;
import fpt.group3.swp.reposirory.ShopRepository;
import fpt.group3.swp.service.SellerProductService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.security.Principal;
import java.util.List;

@Controller
@RequestMapping("/seller/products")
@RequiredArgsConstructor
public class SellerProductController {

    private final SellerProductService productService;
    private final ShopRepository shopRepo;

    private long myShopId(Principal principal) {
        if (principal == null) throw new IllegalStateException("Bạn cần đăng nhập");
        String email = principal.getName();
        Shop shop = shopRepo.findByUser_EmailIgnoreCase(email)
                .orElseThrow(() -> new IllegalStateException("Bạn chưa có shop. Vui lòng đăng ký shop trước."));
        return shop.getId();
    }

    // ===== CREATE =====
    @GetMapping("/create")
    public String showCreateForm(Principal principal, Model model) {
        long shopId = myShopId(principal);
        return productService.showCreateForm(shopId, model);
    }

    @PostMapping("/create-preview")
    public String createPreview(@ModelAttribute SellerProductService.CreateProductForm form,
                                @RequestParam(name = "images", required = false) MultipartFile[] images,
                                Principal principal,
                                Model model) {
        form.setShopId(myShopId(principal)); // ép shop hiện tại
        return productService.createPreview(form, images, model);
    }

    @PostMapping("/create")
    public String createFinal(@ModelAttribute SellerProductService.CreateProductForm form,
                              @RequestParam(name = "imageUrls", required = false) List<String> imageUrls,
                              @RequestParam(name = "images", required = false) MultipartFile[] images,
                              @RequestParam(name = "v_g1_name", required = false) List<String> vG1Name,
                              @RequestParam(name = "v_g1_value", required = false) List<String> vG1Value,
                              @RequestParam(name = "v_g2_name", required = false) List<String> vG2Name,
                              @RequestParam(name = "v_g2_value", required = false) List<String> vG2Value,
                              @RequestParam(name = "v_price", required = false) List<String> vPrice,
                              @RequestParam(name = "v_image", required = false) MultipartFile[] vImages,
                              Principal principal) {
        form.setShopId(myShopId(principal)); // ép shop hiện tại
        return productService.createFinal(form, imageUrls, images, vG1Name, vG1Value, vG2Name, vG2Value, vPrice, vImages);
    }

    // ===== LIST =====
    @GetMapping
    public String list(@RequestParam(name = "showDeleted", defaultValue = "false") boolean showDeleted,
                       Principal principal,
                       Model model) {
        long shopId = myShopId(principal);
        return productService.list(shopId, showDeleted, model);
    }

    @PostMapping("/{id}/toggle-delete")
    public String toggleDelete(@PathVariable Long id,
                               @RequestParam(name = "showDeleted", defaultValue = "false") boolean showDeleted,
                               Principal principal) {
        long shopId = myShopId(principal);
        return productService.toggleDelete(id, shopId, showDeleted);
    }

    @PostMapping("/{id}/toggle-status")
    public String toggleStatus(@PathVariable Long id,
                               @RequestParam(name = "showDeleted", defaultValue = "false") boolean showDeleted,
                               Principal principal) {
        long shopId = myShopId(principal);
        return productService.toggleStatus(id, shopId, showDeleted);
    }

    // ===== EDIT =====
    @GetMapping("/{id}/edit")
    public String editPage(@PathVariable Long id, Principal principal, Model model) {
        long shopId = myShopId(principal);
        return productService.editPageOwned(id, shopId, model);
    }

    @PostMapping("/{id}/update-basic")
    public String updateBasic(@PathVariable Long id,
                              @RequestParam String name,
                              @RequestParam(required = false) String description,
                              @RequestParam(required = false) List<Long> categoryIds,
                              @RequestParam(required = false, defaultValue = "false") boolean hasVariants,
                              @RequestParam(required = false) Double price,
                              @RequestParam(required = false) Double basePrice,
                              @RequestParam(name = "addImages", required = false) MultipartFile[] addImages,
                              @RequestParam(name = "removeImageUrl", required = false) List<String> removeImageUrl,
                              @RequestParam(name = "coverImage", required = false) String coverImage,
                              @RequestParam(name = "coverUpload", required = false) MultipartFile coverUpload,
                              Principal principal) {
        long shopId = myShopId(principal);
        return productService.updateBasicOwned(id, shopId, name, description, categoryIds, hasVariants, price, basePrice,
                addImages, removeImageUrl, coverImage, coverUpload);
    }

    @PostMapping("/{id}/update-variants")
    public String updateVariants(@PathVariable Long id,
                                 @RequestParam(name = "variantId") List<Long> variantIds,
                                 @RequestParam(name = "variantPrice", required = false) List<String> variantPrices,
                                 @RequestParam(name = "variantImage", required = false) MultipartFile[] variantImages,
                                 @RequestParam(name = "variantImageFromGallery", required = false) List<String> variantImageFromGallery,
                                 @RequestParam(name = "clearVariantImage", required = false) List<Long> clearImageIds,
                                 @RequestParam(name = "deleteVariant", required = false) List<Long> deleteVariantIds,
                                 Principal principal) {
        long shopId = myShopId(principal);
        return productService.updateVariantsOwned(id, shopId, variantIds, variantPrices,
                variantImages, variantImageFromGallery, clearImageIds, deleteVariantIds);
    }

    @PostMapping("/{id}/variants/{variantId}/delete")
    public String deleteVariant(@PathVariable Long id, @PathVariable Long variantId, Principal principal) {
        long shopId = myShopId(principal);
        return productService.deleteVariantOwned(id, shopId, variantId);
    }
}
