// src/main/java/fpt/group3/swp/service/SellerProductService.java
package fpt.group3.swp.service;

import fpt.group3.swp.common.Status;
import fpt.group3.swp.domain.*;
import fpt.group3.swp.domain.dto.ProductCreateRequest;
import fpt.group3.swp.reposirory.*;
import lombok.Data;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;
import org.springframework.util.StringUtils;
import org.springframework.web.multipart.MultipartFile;

import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class SellerProductService {

    private final UploadService uploadService;
    private final ProductSellingService productSellingService;
    private final CategoryRepository categoryRepo;
    private final ShopRepository shopRepo;
    private final ProductRepository productRepo;
    private final ProductVariantRepository variantRepo;

    // ===== CREATE =====
    @Transactional(readOnly = true)
    public String showCreateForm(Long shopId, Model model) {
        CreateProductForm form = new CreateProductForm();
        form.setShopId(shopId); // ép theo shop hiện tại
        model.addAttribute("form", form);
        model.addAttribute("categories", categoryRepo.findAll());
        return "seller/product/create/product-create";
    }

    @Transactional
    public String createPreview(CreateProductForm form, MultipartFile[] images, Model model) {
        Shop shop = shopRepo.findById(form.getShopId())
                .orElseThrow(() -> new IllegalArgumentException("Shop not found"));

        List<String> imageUrls = Collections.emptyList();
        if (images != null && images.length > 0) {
            imageUrls = uploadService.handleSaveUploadFiles(images, "products/" + shop.getId())
                    .stream().map(fn -> "products/" + shop.getId() + "/" + fn).toList();
        }

        List<String> g1Values = splitCsv(form.getGroup1Values());
        List<String> g2Values = splitCsv(form.getGroup2Values());

        List<VariantRow> rows = generateVariantRows(form.getGroup1Name(), g1Values,
                form.getGroup2Name(), g2Values);

        model.addAttribute("form", form);
        model.addAttribute("imageUrls", imageUrls);
        model.addAttribute("variantRows", rows);
        return "seller/product/create/product-create-variants";
    }

    @Transactional
    public String createFinal(CreateProductForm form,
                              List<String> imageUrls,
                              MultipartFile[] images,
                              List<String> vG1Name, List<String> vG1Value,
                              List<String> vG2Name, List<String> vG2Value,
                              List<String> vPrice, MultipartFile[] vImages) {

        boolean noVariantDirect = (form.getHasVariants() == null || !form.getHasVariants());
        if (noVariantDirect) {
            if ((imageUrls == null || imageUrls.isEmpty()) && images != null && images.length > 0) {
                imageUrls = uploadService.handleSaveUploadFiles(images, "products/" + form.getShopId())
                        .stream().map(fn -> "products/" + form.getShopId() + "/" + fn).toList();
            }
        }

        ProductCreateRequest req = new ProductCreateRequest();
        req.setName(form.getName());
        req.setDescription(form.getDescription());
        req.setCategoryIds(form.getCategoryIds() == null ? new HashSet<>() : new HashSet<>(form.getCategoryIds()));
        req.setImageUrls(imageUrls == null ? new ArrayList<>() : imageUrls);
        req.setAttributes(new HashMap<>());
        req.setHasVariants(Boolean.TRUE.equals(form.getHasVariants()));

        if (!Boolean.TRUE.equals(form.getHasVariants())) {
            req.setPrice(form.getPrice() == null ? 0d : form.getPrice());
        } else {
            List<ProductCreateRequest.OptionGroupDTO> groups = new ArrayList<>();
            if (StringUtils.hasText(form.getGroup1Name())) {
                ProductCreateRequest.OptionGroupDTO g1 = new ProductCreateRequest.OptionGroupDTO();
                g1.setName(form.getGroup1Name().trim());
                g1.setValues(splitCsv(form.getGroup1Values()));
                groups.add(g1);
            }
            if (StringUtils.hasText(form.getGroup2Name())) {
                ProductCreateRequest.OptionGroupDTO g2 = new ProductCreateRequest.OptionGroupDTO();
                g2.setName(form.getGroup2Name().trim());
                g2.setValues(splitCsv(form.getGroup2Values()));
                groups.add(g2);
            }
            req.setOptionGroups(groups);

            List<ProductCreateRequest.VariantDTO> variants = new ArrayList<>();
            int n = (vPrice == null ? 0 : vPrice.size());
            for (int i = 0; i < n; i++) {
                ProductCreateRequest.VariantDTO v = new ProductCreateRequest.VariantDTO();
                v.setOptions(new LinkedHashMap<>());
                if (vG1Name != null && i < vG1Name.size() && StringUtils.hasText(vG1Name.get(i))) {
                    v.getOptions().put(vG1Name.get(i), vG1Value.get(i));
                }
                if (vG2Name != null && i < vG2Name.size() && StringUtils.hasText(vG2Name.get(i))) {
                    v.getOptions().put(vG2Name.get(i), vG2Value.get(i));
                }
                try { v.setPrice(Double.parseDouble(vPrice.get(i))); } catch (Exception e) { v.setPrice(0d); }

                if (vImages != null && i < vImages.length && vImages[i] != null && !vImages[i].isEmpty()) {
                    List<String> saved = uploadService.handleSaveUploadFiles(new MultipartFile[]{vImages[i]}, "products/" + form.getShopId());
                    if (!saved.isEmpty()) v.setImageUrl("products/" + form.getShopId() + "/" + saved.get(0));
                }
                variants.add(v);
            }
            req.setVariants(variants);
        }

        Long productId = productSellingService.createProduct(form.getShopId(), req);
        return "redirect:/seller/products/create?createdId=" + productId;
    }

    // ===== LIST =====
    @Transactional(readOnly = true)
    public String list(Long shopId, boolean showDeleted, Model model) {
        List<Product> products = showDeleted
                ? productRepo.findAllByShop_IdOrderByUpdatedAtDesc(shopId)
                : productRepo.findAllByShop_IdAndIsDeletedFalseOrderByUpdatedAtDesc(shopId);

        model.addAttribute("shop", shopRepo.findById(shopId).orElse(null));
        model.addAttribute("products", products);
        model.addAttribute("showDeleted", showDeleted);
        return "seller/product/list/product-list";
    }

    @Transactional
    public String toggleDelete(Long id, Long shopId, boolean showDeleted) {
        Product p = productRepo.findById(id).orElseThrow(() -> new IllegalArgumentException("Product not found"));
        assertOwner(p, shopId);
        p.setDeleted(!p.isDeleted());
        productRepo.save(p);
        return "redirect:/seller/products?showDeleted=" + showDeleted;
    }

    @Transactional
    public String toggleStatus(Long id, Long shopId, boolean showDeleted) {
        Product p = productRepo.findById(id).orElseThrow(() -> new IllegalArgumentException("Product not found"));
        assertOwner(p, shopId);
        if (p.isDeleted()) {
            p.setStatus(Status.INACTIVE);
        } else {
            p.setStatus(p.getStatus() == Status.ACTIVE ? Status.INACTIVE : Status.ACTIVE);
        }
        productRepo.save(p);
        return "redirect:/seller/products?showDeleted=" + showDeleted;
    }

    // ===== EDIT =====
    @Transactional(readOnly = true)
    public String editPageOwned(Long id, Long shopId, Model model) {
        Product p = productRepo.findById(id).orElseThrow(() -> new IllegalArgumentException("Product not found"));
        assertOwner(p, shopId);

        List<ProductVariant> variants = variantRepo.findAllByProductIdWithSelections(id);
        Map<Long, String> variantDisplay = new HashMap<>();
        for (ProductVariant v : variants) {
            String disp = v.getSelections().stream()
                    .sorted(Comparator.comparing(s -> s.getGroup().getPosition() == null ? 0 : s.getGroup().getPosition()))
                    .map(s -> s.getGroup().getName() + ":" + s.getValue().getValue())
                    .collect(Collectors.joining(" | "));
            if (!StringUtils.hasText(disp)) disp = "(Biến thể)";
            variantDisplay.put(v.getId(), disp);
        }

        model.addAttribute("p", p);
        model.addAttribute("categories", categoryRepo.findAll());
        model.addAttribute("variants", variants);
        model.addAttribute("variantDisplay", variantDisplay);
        return "seller/product/edit/product-edit";
    }

    @Transactional
    public String updateBasicOwned(Long id, Long shopId, String name, String description,
                                   List<Long> categoryIds, boolean hasVariants,
                                   Double price, Double basePrice,
                                   MultipartFile[] addImages, List<String> removeImageUrl,
                                   String coverImage, MultipartFile coverUpload) {
        Product p = productRepo.findById(id).orElseThrow(() -> new IllegalArgumentException("Product not found"));
        assertOwner(p, shopId);

        p.setName(name);
        p.setDescription(description == null ? "" : description);
        p.setHasVariants(hasVariants);

        Set<Category> newCats = categoryIds == null ? new HashSet<>() :
                new HashSet<>(categoryRepo.findAllById(categoryIds));
        p.setCategories(newCats);

        if (removeImageUrl != null && !removeImageUrl.isEmpty()) {
            p.getImageUrls().removeIf(removeImageUrl::contains);
            if (p.getImageUrl() != null && removeImageUrl.contains(p.getImageUrl())) {
                p.setImageUrl(null);
            }
        }

        if (addImages != null && addImages.length > 0) {
            String targetFolder = "products/" + p.getShop().getId();
            List<String> saved = uploadService.handleSaveUploadFiles(addImages, targetFolder)
                    .stream().map(fn -> targetFolder + "/" + fn).toList();
            p.getImageUrls().addAll(saved);
        }

        if (coverUpload != null && !coverUpload.isEmpty()) {
            String targetFolder = "products/" + p.getShop().getId();
            List<String> saved = uploadService.handleSaveUploadFiles(new MultipartFile[]{coverUpload}, targetFolder);
            if (!saved.isEmpty()) {
                String url = targetFolder + "/" + saved.get(0);
                p.setImageUrl(url);
                if (!p.getImageUrls().contains(url)) p.getImageUrls().add(0, url);
            }
        } else if (coverImage != null && !coverImage.isBlank()) {
            p.setImageUrl(coverImage);
            if (!p.getImageUrls().contains(coverImage)) p.getImageUrls().add(0, coverImage);
        } else if ((p.getImageUrl() == null || p.getImageUrl().isBlank()) && !p.getImageUrls().isEmpty()) {
            p.setImageUrl(p.getImageUrls().get(0));
        }

        if (!hasVariants) {
            double base = price == null ? 0d : price;
            p.setPrice(base); p.setPriceMin(base); p.setPriceMax(base);
        } else {
            p.setPrice(basePrice);
            recalcPriceRange(p, id);
        }

        productRepo.save(p);
        return "redirect:/seller/products/" + id + "/edit?updated=basic";
    }

    @Transactional
    public String updateVariantsOwned(Long id, Long shopId,
                                      List<Long> variantIds, List<String> variantPrices,
                                      MultipartFile[] variantImages, List<String> variantImageFromGallery,
                                      List<Long> clearImageIds, List<Long> deleteVariantIds) {
        Product p = productRepo.findById(id).orElseThrow(() -> new IllegalArgumentException("Product not found"));
        assertOwner(p, shopId);

        Map<Long, ProductVariant> variantMap = variantRepo.findAllById(variantIds).stream()
                .collect(Collectors.toMap(ProductVariant::getId, v -> v));

        String targetFolder = "products/" + p.getShop().getId();

        for (int i = 0; i < variantIds.size(); i++) {
            Long vid = variantIds.get(i);
            if (deleteVariantIds != null && deleteVariantIds.contains(vid)) continue;
            ProductVariant v = variantMap.get(vid);
            if (v == null) continue;

            Double price = null;
            if (variantPrices != null && i < variantPrices.size()) {
                String s = variantPrices.get(i);
                if (s != null && !s.isBlank()) {
                    try { price = Double.parseDouble(s); } catch (Exception ignored) {}
                }
            }
            v.setPrice(price);

            if (variantImages != null && i < variantImages.length && variantImages[i] != null && !variantImages[i].isEmpty()) {
                List<String> saved = uploadService.handleSaveUploadFiles(new MultipartFile[]{variantImages[i]}, targetFolder);
                if (!saved.isEmpty()) v.setImageUrl(targetFolder + "/" + saved.get(0));
            } else if (variantImageFromGallery != null && i < variantImageFromGallery.size()) {
                String pick = variantImageFromGallery.get(i);
                if (pick != null && !pick.isBlank()) v.setImageUrl(pick);
            }

            if (clearImageIds != null && clearImageIds.contains(vid)) v.setImageUrl(null);
        }

        if (deleteVariantIds != null && !deleteVariantIds.isEmpty()) {
            for (Long vid : deleteVariantIds) variantRepo.deleteById(vid);
        }

        recalcPriceRange(p, id);
        if ((p.getImageUrl() == null || p.getImageUrl().isBlank()) && !p.getImageUrls().isEmpty()) {
            p.setImageUrl(p.getImageUrls().get(0));
        }

        productRepo.save(p);
        return "redirect:/seller/products/" + id + "/edit?updated=variants";
    }

    @Transactional
    public String deleteVariantOwned(Long productId, Long shopId, Long variantId) {
        ProductVariant v = variantRepo.findById(variantId)
                .orElseThrow(() -> new IllegalArgumentException("Variant not found"));
        if (!Objects.equals(v.getProduct().getId(), productId)) {
            throw new IllegalArgumentException("Variant not belong to product");
        }
        // check chủ sở hữu theo productId
        Product p = productRepo.findById(productId).orElseThrow();
        assertOwner(p, shopId);

        variantRepo.delete(v);
        recalcPriceRange(p, productId);
        productRepo.save(p);
        return "redirect:/seller/products/" + productId + "/edit?deleted=variant";
    }

    private void assertOwner(Product p, Long shopId) {
        if (p.getShop() == null || !Objects.equals(p.getShop().getId(), shopId)) {
            throw new IllegalArgumentException("Bạn không có quyền thao tác sản phẩm này");
        }
    }

    // ===== DTO dùng cho form =====
    @Data
    public static class CreateProductForm {
        private Long shopId;
        private String name;
        private String description;
        private List<Long> categoryIds;
        private Boolean hasVariants;
        private Double price;
        private String group1Name;
        private String group1Values;
        private String group2Name;
        private String group2Values;
    }

    @Data
    public static class VariantRow {
        private String g1Name, g1Value;
        private String g2Name, g2Value;
        private String display;
    }

    private static List<String> splitCsv(String csv) {
        if (!StringUtils.hasText(csv)) return Collections.emptyList();
        return Arrays.stream(csv.split(","))
                .map(String::trim).filter(s -> !s.isEmpty()).distinct().collect(Collectors.toList());
    }

    private static List<VariantRow> generateVariantRows(String g1Name, List<String> g1Values,
                                                        String g2Name, List<String> g2Values) {
        List<VariantRow> rows = new ArrayList<>();
        if (g1Values.isEmpty() && g2Values.isEmpty()) return rows;

        if (!g1Values.isEmpty() && !g2Values.isEmpty()) {
            for (String v1 : g1Values) for (String v2 : g2Values) {
                VariantRow r = new VariantRow();
                r.setG1Name(g1Name); r.setG1Value(v1);
                r.setG2Name(g2Name); r.setG2Value(v2);
                r.setDisplay(g1Name + ":" + v1 + " | " + g2Name + ":" + v2);
                rows.add(r);
            }
        } else if (!g1Values.isEmpty()) {
            for (String v1 : g1Values) {
                VariantRow r = new VariantRow();
                r.setG1Name(g1Name); r.setG1Value(v1);
                r.setDisplay(g1Name + ":" + v1);
                rows.add(r);
            }
        } else {
            for (String v2 : g2Values) {
                VariantRow r = new VariantRow();
                r.setG2Name(g2Name); r.setG2Value(v2);
                r.setDisplay(g2Name + ":" + v2);
                rows.add(r);
            }
        }
        return rows;
    }

    private void recalcPriceRange(Product p, Long productId) {
        List<ProductVariant> remain = variantRepo.findAllByProductIdWithSelections(productId);
        double base = p.getPrice() == null ? 0d : p.getPrice();
        double min = Double.MAX_VALUE, max = 0d;
        for (ProductVariant v : remain) {
            double pr = v.getPrice() != null ? v.getPrice() : base;
            min = Math.min(min, pr); max = Math.max(max, pr);
        }
        if (min == Double.MAX_VALUE) { min = base; max = base; }
        p.setPriceMin(min); p.setPriceMax(max);
    }
}
