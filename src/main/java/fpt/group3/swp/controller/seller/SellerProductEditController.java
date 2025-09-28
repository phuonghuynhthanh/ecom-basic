//package fpt.group3.swp.controller.seller;
//
//import fpt.group3.swp.domain.*;
//import fpt.group3.swp.reposirory.*;
//import fpt.group3.swp.service.UploadService;
//import lombok.RequiredArgsConstructor;
//import org.springframework.stereotype.Controller;
//import org.springframework.transaction.annotation.Transactional;
//import org.springframework.ui.Model;
//import org.springframework.util.StringUtils;
//import org.springframework.web.bind.annotation.*;
//import org.springframework.web.multipart.MultipartFile;
//
//import java.util.*;
//import java.util.stream.Collectors;
//
//@Controller
//@RequestMapping("/seller/products")
//@RequiredArgsConstructor
//public class SellerProductEditController {
//
//    private final ProductRepository productRepo;
//    private final CategoryRepository categoryRepo;
//    private final ProductVariantRepository variantRepo;
//    private final UploadService uploadService;
//
//    // ===== HIỂN THỊ TRANG SỬA =====
//    @GetMapping("/{id}/edit")
//    @Transactional(readOnly = true)
//    public String editPage(@PathVariable Long id, Model model) {
//        Product p = productRepo.findById(id)
//                .orElseThrow(() -> new IllegalArgumentException("Product not found"));
//
//        // Lấy variants + selections nếu có
//        List<ProductVariant> variants = variantRepo.findAllByProductIdWithSelections(id);
//
//        // Chuẩn bị string hiển thị tổ hợp
//        Map<Long, String> variantDisplay = new HashMap<>();
//        for (ProductVariant v : variants) {
//            String disp = v.getSelections().stream()
//                    .sorted(Comparator.comparing(s -> s.getGroup().getPosition() == null ? 0 : s.getGroup().getPosition()))
//                    .map(s -> s.getGroup().getName() + ":" + s.getValue().getValue())
//                    .collect(Collectors.joining(" | "));
//            if (!StringUtils.hasText(disp)) disp = "(Biến thể)";
//            variantDisplay.put(v.getId(), disp);
//        }
//
//        model.addAttribute("p", p);
//        model.addAttribute("categories", categoryRepo.findAll());
//        model.addAttribute("variants", variants);
//        model.addAttribute("variantDisplay", variantDisplay);
//        return "seller/product-edit";
//    }
//
//    // ===== CẬP NHẬT THÔNG TIN CƠ BẢN + GALLERY =====
//    @PostMapping("/{id}/update-basic")
//    @Transactional
//    public String updateBasic(@PathVariable Long id,
//                              @RequestParam String name,
//                              @RequestParam(required = false) String description,
//                              @RequestParam(required = false) List<Long> categoryIds,
//                              @RequestParam(required = false, defaultValue = "false") boolean hasVariants,
//                              @RequestParam(required = false) Double price,      // dùng khi !hasVariants
//                              @RequestParam(required = false) Double basePrice,  // dùng khi hasVariants
//                              @RequestParam(name = "addImages", required = false) MultipartFile[] addImages,
//                              @RequestParam(name = "removeImageUrl", required = false) List<String> removeImageUrl,
//                              @RequestParam(name = "coverImage", required = false) String coverImage,
//                              @RequestParam(name = "coverUpload", required = false) MultipartFile coverUpload) {
//        Product p = productRepo.findById(id)
//                .orElseThrow(() -> new IllegalArgumentException("Product not found"));
//
//        p.setName(name);
//        p.setDescription(description == null ? "" : description);
//        p.setHasVariants(hasVariants);
//
//        // Danh mục
//        Set<Category> newCats = categoryIds == null ? new HashSet<>() :
//                new HashSet<>(categoryRepo.findAllById(categoryIds));
//        p.setCategories(newCats);
//
//        // Xóa ảnh khỏi gallery
//        if (removeImageUrl != null && !removeImageUrl.isEmpty()) {
//            p.getImageUrls().removeIf(removeImageUrl::contains);
//            // nếu cover hiện tại bị xóa, reset
//            if (p.getImageUrl() != null && removeImageUrl.contains(p.getImageUrl())) {
//                p.setImageUrl(null);
//            }
//        }
//
//        // Thêm ảnh mới vào gallery
//        if (addImages != null && addImages.length > 0) {
//            String targetFolder = "products/" + p.getShop().getId();
//            List<String> saved = uploadService.handleSaveUploadFiles(addImages, targetFolder)
//                    .stream().map(fn -> targetFolder + "/" + fn).toList();
//            p.getImageUrls().addAll(saved);
//        }
//
//        // Ảnh đại diện: ưu tiên coverUpload > coverImage > (fallback = ảnh đầu)
//        if (coverUpload != null && !coverUpload.isEmpty()) {
//            String targetFolder = "products/" + p.getShop().getId();
//            List<String> saved = uploadService.handleSaveUploadFiles(new MultipartFile[]{coverUpload}, targetFolder);
//            if (!saved.isEmpty()) {
//                String url = targetFolder + "/" + saved.get(0);
//                p.setImageUrl(url);
//                if (!p.getImageUrls().contains(url)) p.getImageUrls().add(0, url);
//            }
//        } else if (coverImage != null && !coverImage.isBlank()) {
//            p.setImageUrl(coverImage);
//            if (!p.getImageUrls().contains(coverImage)) p.getImageUrls().add(0, coverImage);
//        } else if ((p.getImageUrl() == null || p.getImageUrl().isBlank()) && !p.getImageUrls().isEmpty()) {
//            p.setImageUrl(p.getImageUrls().get(0));
//        }
//
//        // Giá
//        if (!hasVariants) {
//            double base = price == null ? 0d : price;
//            p.setPrice(base);
//            p.setPriceMin(base);
//            p.setPriceMax(base);
//        } else {
//            // Lưu giá cơ bản (fallback cho biến thể không set giá)
//            p.setPrice(basePrice);
//            // Re-calc range vì base fallback có thể mới
//            List<ProductVariant> remain = variantRepo.findAllByProductIdWithSelections(id);
//            double base = p.getPrice() == null ? 0d : p.getPrice();
//            double min = Double.MAX_VALUE, max = 0d;
//            for (ProductVariant v : remain) {
//                double pr = v.getPrice() != null ? v.getPrice() : base;
//                min = Math.min(min, pr); max = Math.max(max, pr);
//            }
//            if (min == Double.MAX_VALUE) { min = base; max = base; }
//            p.setPriceMin(min); p.setPriceMax(max);
//        }
//
//        productRepo.save(p);
//        return "redirect:/seller/products/" + id + "/edit?updated=basic";
//    }
//
//    // ===== CẬP NHẬT GIÁ & ẢNH THEO BIẾN THỂ =====
//    @PostMapping("/{id}/update-variants")
//    @Transactional
//    public String updateVariants(@PathVariable Long id,
//                                 @RequestParam(name = "variantId") List<Long> variantIds,
//                                 @RequestParam(name = "variantPrice", required = false) List<String> variantPrices,
//                                 @RequestParam(name = "variantImage", required = false) MultipartFile[] variantImages,
//                                 @RequestParam(name = "variantImageFromGallery", required = false) List<String> variantImageFromGallery,
//                                 @RequestParam(name = "clearVariantImage", required = false) List<Long> clearImageIds,
//                                 @RequestParam(name = "deleteVariant", required = false) List<Long> deleteVariantIds) {
//        Product p = productRepo.findById(id)
//                .orElseThrow(() -> new IllegalArgumentException("Product not found"));
//
//        Map<Long, ProductVariant> variantMap = variantRepo.findAllById(variantIds).stream()
//                .collect(Collectors.toMap(ProductVariant::getId, v -> v));
//
//        String targetFolder = "products/" + p.getShop().getId();
//
//        for (int i = 0; i < variantIds.size(); i++) {
//            Long vid = variantIds.get(i);
//
//            // nếu đánh dấu xóa -> bỏ qua update, xóa ở bước sau
//            if (deleteVariantIds != null && deleteVariantIds.contains(vid)) continue;
//
//            ProductVariant v = variantMap.get(vid);
//            if (v == null) continue;
//
//            // Giá riêng của biến thể
//            Double price = null;
//            if (variantPrices != null && i < variantPrices.size()) {
//                String s = variantPrices.get(i);
//                if (s != null && !s.isBlank()) {
//                    try { price = Double.parseDouble(s); } catch (Exception ignored) {}
//                }
//            }
//            v.setPrice(price);
//
//            // Ảnh biến thể: ưu tiên upload > chọn từ gallery > giữ nguyên
//            if (variantImages != null && i < variantImages.length
//                    && variantImages[i] != null && !variantImages[i].isEmpty()) {
//                List<String> saved = uploadService.handleSaveUploadFiles(
//                        new MultipartFile[]{variantImages[i]}, targetFolder);
//                if (!saved.isEmpty()) v.setImageUrl(targetFolder + "/" + saved.get(0));
//            } else if (variantImageFromGallery != null && i < variantImageFromGallery.size()) {
//                String pick = variantImageFromGallery.get(i);
//                if (pick != null && !pick.isBlank()) {
//                    v.setImageUrl(pick);
//                }
//            }
//
//            // Clear ảnh
//            if (clearImageIds != null && clearImageIds.contains(vid)) {
//                v.setImageUrl(null);
//            }
//        }
//
//        // Xóa các biến thể được tick
//        if (deleteVariantIds != null && !deleteVariantIds.isEmpty()) {
//            for (Long vid : deleteVariantIds) variantRepo.deleteById(vid);
//        }
//
//        // Tính lại khoảng giá
//        List<ProductVariant> remain = variantRepo.findAllByProductIdWithSelections(id);
//        double base = p.getPrice() == null ? 0d : p.getPrice(); // fallback
//        double min = Double.MAX_VALUE, max = 0d;
//        for (ProductVariant v : remain) {
//            double pr = v.getPrice() != null ? v.getPrice() : base;
//            min = Math.min(min, pr); max = Math.max(max, pr);
//        }
//        if (min == Double.MAX_VALUE) { min = base; max = base; }
//        p.setPriceMin(min); p.setPriceMax(max);
//
//        // đảm bảo có ảnh đại diện
//        if ((p.getImageUrl() == null || p.getImageUrl().isBlank()) && !p.getImageUrls().isEmpty()) {
//            p.setImageUrl(p.getImageUrls().get(0));
//        }
//
//        productRepo.save(p);
//        return "redirect:/seller/products/" + id + "/edit?updated=variants";
//    }
//
//
//    // ===== XÓA MỘT BIẾN THỂ (tuỳ chọn) =====
//    @PostMapping("/{id}/variants/{variantId}/delete")
//    @Transactional
//    public String deleteVariant(@PathVariable Long id, @PathVariable Long variantId) {
//        ProductVariant v = variantRepo.findById(variantId)
//                .orElseThrow(() -> new IllegalArgumentException("Variant not found"));
//        if (!Objects.equals(v.getProduct().getId(), id)) {
//            throw new IllegalArgumentException("Variant not belong to product");
//        }
//        variantRepo.delete(v);
//
//        // Sau khi xoá, cập nhật lại range
//        Product p = productRepo.findById(id).orElseThrow();
//        List<ProductVariant> remain = variantRepo.findAllByProductIdWithSelections(id);
//        if (remain.isEmpty()) {
//            double base = p.getPrice() == null ? 0d : p.getPrice();
//            p.setPriceMin(base); p.setPriceMax(base);
//        } else {
//            double min = Double.MAX_VALUE, max = 0d;
//            for (ProductVariant r : remain) {
//                double pr = r.getPrice() != null ? r.getPrice() : (p.getPrice() == null ? 0d : p.getPrice());
//                min = Math.min(min, pr); max = Math.max(max, pr);
//            }
//            if (min == Double.MAX_VALUE) { min = 0d; max = 0d; }
//            p.setPriceMin(min); p.setPriceMax(max);
//        }
//        productRepo.save(p);
//        return "redirect:/seller/products/" + id + "/edit?deleted=variant";
//    }
//}
