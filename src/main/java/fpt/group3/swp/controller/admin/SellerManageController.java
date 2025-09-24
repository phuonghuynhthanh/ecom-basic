package fpt.group3.swp.controller.admin;

import fpt.group3.swp.common.VerifyStatus;
import fpt.group3.swp.domain.Shop;
import fpt.group3.swp.domain.dto.SellerRegistrationDTO;
import fpt.group3.swp.reposirory.ShopRepository;
import fpt.group3.swp.service.SellerService;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;
import java.util.Map;
import java.util.HashMap;
import java.util.ArrayList;

@Controller
@RequiredArgsConstructor
public class SellerManageController {

    private final SellerService sellerService;
    private final ShopRepository shopRepo;

    /** Lấy userId từ session */
    private Long getUserIdFromSession(HttpSession session) {
        Object id = session.getAttribute("id");
        if (id == null) throw new IllegalStateException("User chưa đăng nhập");
        return Long.valueOf(id.toString()); // an toàn cho Integer/String/Long
    }

    // ===== CUSTOMER: hiển thị form đăng ký Seller =====
    @GetMapping("/seller/register")
    public String showRegisterForm(Model model, HttpSession session) {
        Long userId = getUserIdFromSession(session);

        Shop existing = shopRepo.findByUser_Id(userId).orElse(null);
        SellerRegistrationDTO dto = new SellerRegistrationDTO();

        if (existing != null) {
            dto.setDisplayName(existing.getDisplayName());
            dto.setDescription(existing.getDescription());
            dto.setPickupAddress(existing.getPickupAddress());
            dto.setReturnAddress(existing.getReturnAddress());
            dto.setContactPhone(existing.getContactPhone());
            dto.setBankCode(existing.getBankCode());
            dto.setBankAccountNo(existing.getBankAccountNo());
            dto.setBankAccountName(existing.getBankAccountName());
            model.addAttribute("currentStatus", existing.getVerifyStatus());
        } else {
            model.addAttribute("currentStatus", VerifyStatus.REJECTED); // coi như chưa đăng ký
        }

        model.addAttribute("sellerForm", dto);
        return "seller/auth/register"; // JSP ở /WEB-INF/views/seller/auth/register.jsp
    }

    // Xử lý submit
    @PostMapping("/seller/register")
    public String submitRegister(@Valid @ModelAttribute("sellerForm") SellerRegistrationDTO form,
                                 BindingResult br,
                                 RedirectAttributes ra,
                                 HttpSession session,
                                 Model model) {
        if (br.hasErrors()) {
            model.addAttribute("error", "Vui lòng kiểm tra lại các trường bắt buộc.");
            return "seller/auth/register";
        }
        try {
            Long userId = getUserIdFromSession(session);
            Shop shop = sellerService.submit(userId, form);
            ra.addFlashAttribute("success", "Đã gửi yêu cầu. Trạng thái hiện tại: " + shop.getVerifyStatus());
            return "redirect:/seller/register";
        } catch (Exception ex) {
            model.addAttribute("error", ex.getMessage());
            return "seller/auth/register";
        }
    }

    // ===== ADMIN: danh sách đang chờ duyệt =====
    @GetMapping("/admin/seller/requests")
    public String listPending(Model model) {
        // Get pending requests
        List<Shop> pending = shopRepo.findAllByVerifyStatus(VerifyStatus.PENDING);
        model.addAttribute("pending", pending);

        // Set up layout attributes
        model.addAttribute("pageTitle", "Duyệt yêu cầu Seller");
        model.addAttribute("pageDescription", "Quản lý và xét duyệt các yêu cầu đăng ký bán hàng");
        

        // Set up content page for master layout
        model.addAttribute("contentPage", "/WEB-INF/view/admin/seller/seller-requests-content.jsp");
        
        return "admin/seller/seller-requests";
    }

    @PostMapping("/admin/seller/{shopId}/approve")
    public String approve(@PathVariable Long shopId, HttpSession session, RedirectAttributes ra) {
        try {
            Long adminId = getUserIdFromSession(session);
            sellerService.approve(shopId, adminId);
            ra.addFlashAttribute("success", "Đã duyệt shop #" + shopId);
        } catch (Exception e) {
            ra.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/admin/seller/requests";
    }

    @PostMapping("/admin/seller/{shopId}/reject")
    public String reject(@PathVariable Long shopId, HttpSession session, RedirectAttributes ra) {
        try {
            Long adminId = getUserIdFromSession(session);
            sellerService.reject(shopId, adminId);
            ra.addFlashAttribute("success", "Đã từ chối shop #" + shopId);
        } catch (Exception e) {
            ra.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/admin/seller/requests";
    }
}
