//// src/main/java/fpt/group3/swp/web/AccountChangePasswordController.java
//package fpt.group3.swp.controller.client;
//
//import fpt.group3.swp.domain.User;
//import fpt.group3.swp.reposirory.UserRepository;
//import lombok.RequiredArgsConstructor;
//import org.springframework.security.crypto.password.PasswordEncoder;
//import org.springframework.stereotype.Controller;
//import org.springframework.transaction.annotation.Transactional;
//import org.springframework.ui.Model;
//import org.springframework.util.StringUtils;
//import org.springframework.web.bind.annotation.*;
//
//import java.security.Principal;
//import java.util.Objects;
//import java.util.Optional;
//
//@Controller
//@RequestMapping("/account/change-password")
//@RequiredArgsConstructor
//public class AccountChangePasswordController {
//
//    private final UserRepository userRepo;
//    // Cho phép optional nếu dự án của bạn chưa dùng Spring Security (DEV)
//    private final Optional<PasswordEncoder> passwordEncoder;
//
//    // GET: hiển thị form đổi mật khẩu
//    @GetMapping
//    public String viewChangePage(@RequestParam(required = false) Long userId,
//                                 Principal principal,
//                                 Model model) {
//        Long resolvedId = resolveUser(userId, principal).getId();
//        model.addAttribute("userId", resolvedId); // để DEV test không login
//        return "account/change-password"; // JSP bên dưới
//    }
//
//    // POST: xử lý đổi mật khẩu
//    @PostMapping
//    @Transactional
//    public String doChange(@RequestParam(required = false) Long userId, // DEV
//                           Principal principal,
//                           @RequestParam String currentPassword,
//                           @RequestParam String newPassword,
//                           @RequestParam String confirmPassword,
//                           Model model) {
//
//        User u = resolveUser(userId, principal);
//
//        // Validate cơ bản
//        if (!Objects.equals(newPassword, confirmPassword)) {
//            model.addAttribute("error", "pw_confirm");
//            model.addAttribute("msg", "Mật khẩu xác nhận không khớp.");
//            model.addAttribute("userId", u.getId());
//            return "account/change-password";
//        }
//        if (newPassword == null || newPassword.trim().length() < 8) {
//            model.addAttribute("error", "pw_short");
//            model.addAttribute("msg", "Mật khẩu mới phải có ít nhất 8 ký tự.");
//            model.addAttribute("userId", u.getId());
//            return "account/change-password";
//        }
//
//        // Kiểm tra mật khẩu hiện tại
//        if (passwordEncoder.isPresent()) {
//            if (!passwordEncoder.get().matches(currentPassword, u.getPassword())) {
//                model.addAttribute("error", "pw_current");
//                model.addAttribute("msg", "Mật khẩu hiện tại không đúng.");
//                model.addAttribute("userId", u.getId());
//                return "account/change-password";
//            }
//            u.setPassword(passwordEncoder.get().encode(newPassword));
//        } else {
//            // DEV ONLY (nếu chưa cấu hình PasswordEncoder)
//            if (!Objects.equals(currentPassword, u.getPassword())) {
//                model.addAttribute("error", "pw_current");
//                model.addAttribute("msg", "Mật khẩu hiện tại không đúng (DEV).");
//                model.addAttribute("userId", u.getId());
//                return "account/change-password";
//            }
//            u.setPassword(newPassword);
//        }
//
//        userRepo.save(u);
//
//        return "redirect:/account/profile?updated=password&userId=" + u.getId();
//    }
//
//    // ===== Helpers =====
//    private User resolveUser(Long paramUserId, Principal principal) {
//        if (principal != null && StringUtils.hasText(principal.getName())) {
//            User user = userRepo.findByEmail(principal.getName());
//            if (user == null) {
//                throw new IllegalArgumentException("User not found by principal");
//            }
//            return user;
//        }
//
//        if (paramUserId != null) {
//            return userRepo.findById(paramUserId)
//                    .orElseThrow(() -> new IllegalArgumentException("Không tìm thấy user theo userId"));
//        }
//        throw new IllegalArgumentException("Thiếu ngữ cảnh user (login hoặc ?userId)");
//    }
//}
