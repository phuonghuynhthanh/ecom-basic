//package fpt.group3.swp.controller.seller;
//
//import fpt.group3.swp.common.Status;
//import fpt.group3.swp.domain.Product;
//import fpt.group3.swp.reposirory.ProductRepository;
//import fpt.group3.swp.reposirory.ShopRepository;
//import lombok.RequiredArgsConstructor;
//import org.springframework.stereotype.Controller;
//import org.springframework.transaction.annotation.Transactional;
//import org.springframework.ui.Model;
//import org.springframework.web.bind.annotation.*;
//
//import java.util.List;
//
//@Controller
//@RequestMapping("/seller/products")
//@RequiredArgsConstructor
//public class SellerProductListController {
//
//    private final ProductRepository productRepo;
//    private final ShopRepository shopRepo;
//
//    // Danh sách sản phẩm của shop
//    @GetMapping
//    @Transactional(readOnly = true)
//    public String list(@RequestParam Long shopId,
//                       @RequestParam(name = "showDeleted", defaultValue = "false") boolean showDeleted,
//                       Model model) {
//        List<Product> products = showDeleted
//                ? productRepo.findAllByShop_IdOrderByUpdatedAtDesc(shopId)
//                : productRepo.findAllByShop_IdAndIsDeletedFalseOrderByUpdatedAtDesc(shopId);
//
//        model.addAttribute("shop", shopRepo.findById(shopId).orElse(null));
//        model.addAttribute("products", products);
//        model.addAttribute("showDeleted", showDeleted);
//        model.addAttribute("shopId", shopId);
//        return "seller/product-list";
//    }
//
//    // Toggle xóa mềm / khôi phục
//    @PostMapping("/{id}/toggle-delete")
//    @Transactional
//    public String toggleDelete(@PathVariable Long id,
//                               @RequestParam Long shopId,
//                               @RequestParam(name = "showDeleted", defaultValue = "false") boolean showDeleted) {
//        Product p = productRepo.findById(id).orElseThrow(() -> new IllegalArgumentException("Product not found"));
//        p.setDeleted(!p.isDeleted());
//        productRepo.save(p);
//        return "redirect:/seller/products?shopId=" + shopId + "&showDeleted=" + showDeleted;
//    }
//
//    // Bật/tắt bán (ACTIVE/INACTIVE)
//    @PostMapping("/{id}/toggle-status")
//    @Transactional
//    public String toggleStatus(@PathVariable Long id,
//                               @RequestParam Long shopId,
//                               @RequestParam(name = "showDeleted", defaultValue = "false") boolean showDeleted) {
//        Product p = productRepo.findById(id).orElseThrow(() -> new IllegalArgumentException("Product not found"));
//
//        // Nếu đang xóa mềm thì chỉ cho phép status = INACTIVE để tránh bán nhầm
//        if (p.isDeleted()) {
//            p.setStatus(Status.INACTIVE);
//        } else {
//            p.setStatus(p.getStatus() == Status.ACTIVE ? Status.INACTIVE : Status.ACTIVE);
//        }
//        productRepo.save(p);
//        return "redirect:/seller/products?shopId=" + shopId + "&showDeleted=" + showDeleted;
//    }
//}
