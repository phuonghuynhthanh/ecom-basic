//package fpt.group3.swp.service;
//
//import fpt.group3.swp.domain.*;
//import fpt.group3.swp.domain.dto.ProductCreateRequest;
//import fpt.group3.swp.reposirory.*;
//import lombok.RequiredArgsConstructor;
//import org.springframework.stereotype.Service;
//import org.springframework.transaction.annotation.Transactional;
//
//import java.util.*;
//
//@Service
//@RequiredArgsConstructor
//@Transactional
//public class ProductSellingService {
//
//    private final ShopRepository shopRepo;
//    private final CategoryRepository categoryRepo;
//    private final ProductRepository productRepo;
//    private final ProductOptionGroupRepository groupRepo;
//    private final ProductOptionValueRepository valueRepo;
//    private final ProductVariantRepository variantRepo;
//
//    /** Tạo sản phẩm cơ bản: có/không biến thể, không quản lý kho */
//    public Long createProduct(long shopId, ProductCreateRequest req) {
//        Shop shop = shopRepo.findById(shopId)
//                .orElseThrow(() -> new IllegalArgumentException("Shop not found"));
//
//        // 1) Product core
//        Product p = new Product();
//        p.setShop(shop);
//        p.setName(req.getName());
//        p.setDescription(req.getDescription());
//        p.setHasVariants(Boolean.TRUE.equals(req.getHasVariants()));
//        p.setAttributes(req.getAttributes() == null ? new HashMap<>() : req.getAttributes());
//
//        if (req.getImageUrls() != null && !req.getImageUrls().isEmpty()) {
//            p.setImageUrls(new ArrayList<>(req.getImageUrls()));
//            p.setImageUrl(req.getImageUrls().get(0));
//        }
//
//        if (req.getCategoryIds() != null && !req.getCategoryIds().isEmpty()) {
//            Set<Category> cats = new HashSet<>(categoryRepo.findAllById(req.getCategoryIds()));
//            p.setCategories(cats);
//        }
//
//        // 2) Không biến thể: chỉ cần price và range = price
//        if (!Boolean.TRUE.equals(req.getHasVariants())) {
//            double basePrice = req.getPrice() == null ? 0d : req.getPrice();
//            p.setPrice(basePrice);
//            p.setPriceMin(basePrice);
//            p.setPriceMax(basePrice);
//            productRepo.save(p);
//            return p.getId();
//        }
//
//        // 3) Có biến thể: tạo nhóm/giá trị + biến thể (giá/ảnh theo biến thể)
//        productRepo.save(p); // cần id
//
//        // 3.1 nhóm & giá trị
//        Map<String, ProductOptionGroup> groupByName = new LinkedHashMap<>();
//        if (req.getOptionGroups() != null) {
//            int gpos = 0;
//            for (ProductCreateRequest.OptionGroupDTO g : req.getOptionGroups()) {
//                ProductOptionGroup gg = new ProductOptionGroup();
//                gg.setProduct(p);
//                gg.setName(g.getName());
//                gg.setPosition(gpos++);
//                groupRepo.save(gg);
//                groupByName.put(gg.getName(), gg);
//
//                int vpos = 0;
//                for (String val : g.getValues()) {
//                    ProductOptionValue vv = new ProductOptionValue();
//                    vv.setGroup(gg);
//                    vv.setValue(val);
//                    vv.setPosition(vpos++);
//                    valueRepo.save(vv);
//                    gg.getValues().add(vv);
//                }
//            }
//        }
//
//        // 3.2 biến thể
//        double minPrice = Double.MAX_VALUE, maxPrice = 0d;
//        double fallback = (req.getPrice() != null ? req.getPrice() : 0d);
//
//        if (req.getVariants() != null && !req.getVariants().isEmpty()) {
//            for (ProductCreateRequest.VariantDTO v : req.getVariants()) {
//                ProductVariant variant = new ProductVariant();
//                variant.setProduct(p);
//                variant.setPrice(v.getPrice());           // null -> dùng fallback khi render
//                variant.setImageUrl(v.getImageUrl());
//                variantRepo.save(variant);
//
//                if (v.getOptions() != null) {
//                    for (Map.Entry<String, String> e : v.getOptions().entrySet()) {
//                        String gName = e.getKey();
//                        String valName = e.getValue();
//                        ProductOptionGroup gg = groupByName.get(gName);
//                        if (gg == null) throw new IllegalArgumentException("Unknown option group: " + gName);
//
//                        ProductOptionValue vv = gg.getValues().stream()
//                                .filter(x -> x.getValue().equals(valName))
//                                .findFirst()
//                                .orElseThrow(() -> new IllegalArgumentException(
//                                        "Unknown option value: " + valName + " in group " + gName));
//
//                        ProductVariantSelection sel = new ProductVariantSelection();
//                        sel.setVariant(variant);
//                        sel.setGroup(gg);
//                        sel.setValue(vv);
//                        variant.getSelections().add(sel);
//                    }
//                }
//
//                double priceForRange = v.getPrice() != null ? v.getPrice() : fallback;
//                minPrice = Math.min(minPrice, priceForRange);
//                maxPrice = Math.max(maxPrice, priceForRange);
//            }
//        }
//
//        if (minPrice == Double.MAX_VALUE) { // không set giá ở bất kỳ biến thể nào
//            minPrice = fallback;
//            maxPrice = fallback;
//        }
//
//        p.setPrice(null); // tránh hiểu nhầm khi đã có biến thể
//        p.setPriceMin(minPrice);
//        p.setPriceMax(maxPrice);
//        productRepo.save(p);
//
//        return p.getId();
//    }
//}
