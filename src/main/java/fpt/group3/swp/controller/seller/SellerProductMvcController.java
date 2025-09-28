//package fpt.group3.swp.controller.seller;
//
//import fpt.group3.swp.domain.Category;
//import fpt.group3.swp.domain.Shop;
//import fpt.group3.swp.domain.dto.ProductCreateRequest;
//import fpt.group3.swp.reposirory.CategoryRepository;
//import fpt.group3.swp.reposirory.ShopRepository;
//import fpt.group3.swp.service.UploadService;
//import fpt.group3.swp.service.ProductSellingService;
//import lombok.Data;
//import lombok.RequiredArgsConstructor;
//import org.springframework.stereotype.Controller;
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
//public class SellerProductMvcController {
//
//    private final UploadService uploadService;
//    private final ProductSellingService productSellingService;
//    private final CategoryRepository categoryRepo;
//    private final ShopRepository shopRepo;
//
//    // ===== B1: Hiển thị form tạo sản phẩm =====
//    @GetMapping("/create")
//    public String showCreateForm(@RequestParam(name = "shopId", required = false) Long shopId,
//                                 Model model) {
//        CreateForm form = new CreateForm();
//        if (shopId != null) form.setShopId(shopId);
//        model.addAttribute("form", form);
//        model.addAttribute("categories", categoryRepo.findAll());
//        model.addAttribute("shops", shopRepo.findAll()); // để chọn shop nhanh khi test
//        return "seller/product-create";
//    }
//
//    // ===== B1 -> B2: Sinh preview biến thể từ nhóm/giá trị, đồng thời upload ảnh sản phẩm =====
//    @PostMapping("/create-preview")
//    public String createPreview(@ModelAttribute CreateForm form,
//                                @RequestParam(name = "images", required = false) MultipartFile[] images,
//                                Model model) {
//        // Validate shop
//        Shop shop = shopRepo.findById(form.getShopId())
//                .orElseThrow(() -> new IllegalArgumentException("Shop not found"));
//
//        // Lưu nhiều ảnh sản phẩm ngay ở bước preview, và truyền lại bằng hidden input
//        List<String> imageUrls = uploadService.handleSaveUploadFiles(images, "products/" + shop.getId())
//                .stream().map(fn -> "products/" + shop.getId() + "/" + fn)
//                .collect(Collectors.toList());
//
//        // Parse nhóm & giá trị (CSV)
//        List<String> g1Values = splitCsv(form.getGroup1Values());
//        List<String> g2Values = splitCsv(form.getGroup2Values());
//
//        // Sinh tổ hợp biến thể
//        List<VariantRow> rows = generateVariantRows(form.getGroup1Name(), g1Values,
//                                                    form.getGroup2Name(), g2Values);
//
//        // Đưa data cho JSP B2
//        model.addAttribute("form", form);
//        model.addAttribute("imageUrls", imageUrls);
//        model.addAttribute("variantRows", rows);
//        return "seller/product-create-variants";
//    }
//
//    // ===== B2: Lưu cuối cùng (không biến thể hoặc có biến thể) =====
//    @PostMapping("/create")
//    public String createFinal(@ModelAttribute CreateForm form,
//                              @RequestParam(name = "imageUrls", required = false) List<String> imageUrls, // đã lưu ở preview
//                              // nếu đi thẳng từ B1 (không biến thể), nhận images ở đây:
//                              @RequestParam(name = "images", required = false) MultipartFile[] images,
//                              // dữ liệu biến thể (nếu có):
//                              @RequestParam(name = "v_g1_name", required = false) List<String> vG1Name,
//                              @RequestParam(name = "v_g1_value", required = false) List<String> vG1Value,
//                              @RequestParam(name = "v_g2_name", required = false) List<String> vG2Name,
//                              @RequestParam(name = "v_g2_value", required = false) List<String> vG2Value,
//                              @RequestParam(name = "v_price", required = false) List<String> vPrice,
//                              @RequestParam(name = "v_image", required = false) MultipartFile[] vImages,
//                              Model model) {
//
//        // Nếu người dùng chọn KHÔNG biến thể và submit thẳng từ B1
//        boolean noVariantDirect = (form.getHasVariants() == null || !form.getHasVariants());
//        if (noVariantDirect) {
//            // upload ảnh sản phẩm nếu chưa có (đi thẳng từ B1)
//            if ((imageUrls == null || imageUrls.isEmpty()) && images != null && images.length > 0) {
//                List<String> saved = uploadService.handleSaveUploadFiles(images, "products/" + form.getShopId())
//                        .stream().map(fn -> "products/" + form.getShopId() + "/" + fn)
//                        .collect(Collectors.toList());
//                imageUrls = saved;
//            }
//        }
//
//        // Build DTO gọi service
//        ProductCreateRequest req = new ProductCreateRequest();
//        req.setName(form.getName());
//        req.setDescription(form.getDescription());
//        req.setCategoryIds(form.getCategoryIds() == null ? new HashSet<>() :
//                new HashSet<>(form.getCategoryIds()));
//        req.setImageUrls(imageUrls == null ? new ArrayList<>() : imageUrls);
//        req.setAttributes(new HashMap<>());
//        req.setHasVariants(Boolean.TRUE.equals(form.getHasVariants()));
//
//        if (!Boolean.TRUE.equals(form.getHasVariants())) {
//            req.setPrice(form.getPrice() == null ? 0d : form.getPrice());
//        } else {
//            // Tạo option groups
//            List<ProductCreateRequest.OptionGroupDTO> groups = new ArrayList<>();
//            if (StringUtils.hasText(form.getGroup1Name())) {
//                ProductCreateRequest.OptionGroupDTO g1 = new ProductCreateRequest.OptionGroupDTO();
//                g1.setName(form.getGroup1Name().trim());
//                g1.setValues(splitCsv(form.getGroup1Values()));
//                groups.add(g1);
//            }
//            if (StringUtils.hasText(form.getGroup2Name())) {
//                ProductCreateRequest.OptionGroupDTO g2 = new ProductCreateRequest.OptionGroupDTO();
//                g2.setName(form.getGroup2Name().trim());
//                g2.setValues(splitCsv(form.getGroup2Values()));
//                groups.add(g2);
//            }
//            req.setOptionGroups(groups);
//
//            // Tạo variants từ các array B2
//            List<ProductCreateRequest.VariantDTO> variants = new ArrayList<>();
//            int n = (vPrice == null ? 0 : vPrice.size());
//            for (int i = 0; i < n; i++) {
//                ProductCreateRequest.VariantDTO v = new ProductCreateRequest.VariantDTO();
//                v.setOptions(new LinkedHashMap<>());
//                if (vG1Name != null && i < vG1Name.size() && org.springframework.util.StringUtils.hasText(vG1Name.get(i))) {
//                    v.getOptions().put(vG1Name.get(i), vG1Value.get(i));
//                }
//                if (vG2Name != null && i < vG2Name.size() && org.springframework.util.StringUtils.hasText(vG2Name.get(i))) {
//                    v.getOptions().put(vG2Name.get(i), vG2Value.get(i));
//                }
//                try { v.setPrice(Double.parseDouble(vPrice.get(i))); } catch (Exception e) { v.setPrice(0d); }
//
//                String variantImageUrl = null;
//                if (vImages != null && i < vImages.length && vImages[i] != null && !vImages[i].isEmpty()) {
//                    List<String> saved = uploadService.handleSaveUploadFiles(
//                            new org.springframework.web.multipart.MultipartFile[]{vImages[i]}, "products/" + form.getShopId());
//                    if (!saved.isEmpty()) variantImageUrl = "products/" + form.getShopId() + "/" + saved.get(0);
//                }
//                v.setImageUrl(variantImageUrl);
//                variants.add(v);
//            }
//            req.setVariants(variants);
//        }
//
//        Long productId = productSellingService.createProduct(form.getShopId(), req);
//
//        // Chuyển hướng về trang trống + thông báo
//        model.addAttribute("createdId", productId);
//        return "redirect:/seller/products/create?shopId=" + form.getShopId() + "&createdId=" + productId;
//    }
//
//    // ===== Helpers =====
//
//    @Data
//    public static class CreateForm {
//        private Long shopId;
//        private String name;
//        private String description;
//        private List<Long> categoryIds;
//
//        private Boolean hasVariants; // checkbox
//        private Double price;        // khi không biến thể (single)
//
//        // Khai báo tối đa 2 nhóm
//        private String group1Name;
//        private String group1Values; // CSV: "Đỏ, Xanh"
//        private String group2Name;
//        private String group2Values; // CSV
//    }
//
//    @Data
//    public static class VariantRow {
//        private String g1Name; private String g1Value;
//        private String g2Name; private String g2Value;
//        private String display; // dùng để hiển thị trong bảng
//    }
//
//    private static List<String> splitCsv(String csv) {
//        if (!StringUtils.hasText(csv)) return Collections.emptyList();
//        return Arrays.stream(csv.split(","))
//                .map(String::trim)
//                .filter(s -> !s.isEmpty())
//                .distinct()
//                .collect(Collectors.toList());
//    }
//
//    private static List<VariantRow> generateVariantRows(String g1Name, List<String> g1Values,
//                                                        String g2Name, List<String> g2Values) {
//        List<VariantRow> rows = new ArrayList<>();
//        if (g1Values.isEmpty() && g2Values.isEmpty()) return rows;
//
//        if (!g1Values.isEmpty() && !g2Values.isEmpty()) {
//            for (String v1 : g1Values) {
//                for (String v2 : g2Values) {
//                    VariantRow r = new VariantRow();
//                    r.setG1Name(g1Name); r.setG1Value(v1);
//                    r.setG2Name(g2Name); r.setG2Value(v2);
//                    r.setDisplay(g1Name + ":" + v1 + " | " + g2Name + ":" + v2);
//                    rows.add(r);
//                }
//            }
//        } else if (!g1Values.isEmpty()) {
//            for (String v1 : g1Values) {
//                VariantRow r = new VariantRow();
//                r.setG1Name(g1Name); r.setG1Value(v1);
//                r.setDisplay(g1Name + ":" + v1);
//                rows.add(r);
//            }
//        } else { // only g2
//            for (String v2 : g2Values) {
//                VariantRow r = new VariantRow();
//                r.setG2Name(g2Name); r.setG2Value(v2);
//                r.setDisplay(g2Name + ":" + v2);
//                rows.add(r);
//            }
//        }
//        return rows;
//    }
//}
