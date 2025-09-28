//// src/main/java/fpt/group3/swp/web/AccountProfileController.java
//package fpt.group3.swp.controller.client;
//
//import fpt.group3.swp.domain.User;
//import fpt.group3.swp.reposirory.UserRepository;
//import fpt.group3.swp.service.UploadService;
//import lombok.RequiredArgsConstructor;
//import org.springframework.security.crypto.password.PasswordEncoder;
//import org.springframework.stereotype.Controller;
//import org.springframework.transaction.annotation.Transactional;
//import org.springframework.ui.Model;
//import org.springframework.util.StringUtils;
//import org.springframework.web.bind.annotation.*;
//import org.springframework.web.multipart.MultipartFile;
//
//import java.security.Principal;
//import java.util.List;
//import java.util.Objects;
//import java.util.Optional;
//
//@Controller
//@RequestMapping("/account/profile")
//@RequiredArgsConstructor
//public class AccountProfileController {
//
//    private final UserRepository userRepo;
//    private final UploadService uploadService;
//    private final Optional<PasswordEncoder> passwordEncoder; // autowired optional
//
//    // ========== Xem trang hồ sơ ==========
//    @GetMapping
//    @Transactional(readOnly = true)
//    public String view(@RequestParam(required = false) Long userId,
//                       Principal principal,
//                       Model model) {
//        User u = resolveUser(userId, principal);
//        model.addAttribute("u", u);
//        return "account/profile";
//    }
//
//    // ========== Cập nhật thông tin cơ bản + avatar ==========
//    @PostMapping("/update")
//    @Transactional
//    public String update(@RequestParam(required = false) Long userId, // dev mode
//                         Principal principal,
//                         @RequestParam String fullName,
//                         @RequestParam(required = false) String firstName,
//                         @RequestParam(required = false) String lastName,
//                         @RequestParam String email,
//                         @RequestParam(required = false) String phone,
//                         @RequestParam(required = false) String address,
//                         @RequestParam(name = "removeAvatar", defaultValue = "false") boolean removeAvatar,
//                         @RequestParam(name = "avatarFile", required = false) MultipartFile avatarFile) {
//
//        User u = resolveUser(userId, principal);
//
//        // Email trùng?
//        if (StringUtils.hasText(email) && !email.equalsIgnoreCase(u.getEmail())) {
//            if (userRepo.existsByEmailIgnoreCaseAndIdNot(email, u.getId())) {
//                return "redirect:/account/profile?error=email_exists" + suffixUser(u);
//            }
//            u.setEmail(email.trim());
//        }
//
//        u.setFullName(StringUtils.hasText(fullName) ? fullName.trim() : u.getFullName());
//        u.setFirstName(firstName == null ? null : firstName.trim());
//        u.setLastName(lastName == null ? null : lastName.trim());
//        u.setPhone(phone == null ? null : phone.trim());
//        u.setAddress(address == null ? null : address.trim());
//
//        // Avatar
//        if (removeAvatar) {
//            u.setAvatar(null);
//        }
//        if (avatarFile != null && !avatarFile.isEmpty()) {
//            String folder = "avatars/" + u.getId();
//            List<String> saved = uploadService.handleSaveUploadFiles(new MultipartFile[]{avatarFile}, folder);
//            if (!saved.isEmpty()) {
//                u.setAvatar(folder + "/" + saved.get(0)); // lưu relative url
//            }
//        }
//
//        userRepo.save(u);
//        return "redirect:/account/profile?updated=basic" + suffixUser(u);
//    }
//
//    // ========== Helpers ==========
//    private User resolveUser(Long userId, Principal principal) {
//        // Nếu đã có login: lấy từ principal (ví dụ principal.getName() = email)
//        if (principal != null && StringUtils.hasText(principal.getName())) {
//            User user = userRepo.findByEmail(principal.getName());
//            if (user == null) {
//                throw new IllegalArgumentException("User not found by principal");
//            }
//            return user;
//        }
//        // Dev/test: nhận userId trên query param
//        if (userId != null) {
//            return userRepo.findById(userId)
//                    .orElseThrow(() -> new IllegalArgumentException("User not found by id"));
//        }
//        throw new IllegalArgumentException("No user context (login or ?userId) provided");
//    }
//
//    private String suffixUser(User u) {
//        return "&userId=" + u.getId(); // để dev/test không login vẫn quay lại đúng user
//    }
//}
