// src/main/java/fpt/group3/swp/service/SellerService.java
package fpt.group3.swp.service;

import fpt.group3.swp.common.VerifyStatus;
import fpt.group3.swp.domain.Role;
import fpt.group3.swp.domain.Shop;
import fpt.group3.swp.domain.User;
import fpt.group3.swp.domain.dto.SellerRegistrationDTO;
import fpt.group3.swp.reposirory.RoleRepository;
import fpt.group3.swp.reposirory.ShopRepository;
import fpt.group3.swp.reposirory.UserRepository;
import jakarta.persistence.EntityNotFoundException;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;

@Service
public class SellerService {

    private final ShopRepository shopRepo;
    private final UserRepository userRepo;
    private final RoleRepository roleRepo;

    public SellerService(ShopRepository shopRepo, UserRepository userRepo, RoleRepository roleRepo) {
        this.shopRepo = shopRepo;
        this.userRepo = userRepo;
        this.roleRepo = roleRepo;
    }


    /** Customer nộp/cập nhật đơn → đặt trạng thái PENDING */
    public Shop submit(Long userId, SellerRegistrationDTO dto) {
        User user = userRepo.findById(userId)
                .orElseThrow(() -> new EntityNotFoundException("User not found: " + userId));

        if ("SELLER".equalsIgnoreCase(user.getRole().getName()))
            throw new IllegalStateException("Bạn đã là SELLER");

        // kiểm tra trùng tên shop (nếu đổi tên)
        if (shopRepo.existsByDisplayNameIgnoreCase(dto.getDisplayName())) {
            shopRepo.findByUser_Id(userId).ifPresentOrElse(existing -> {
                if (!dto.getDisplayName().equalsIgnoreCase(existing.getDisplayName()))
                    throw new IllegalStateException("Tên shop đã tồn tại");
            }, () -> { throw new IllegalStateException("Tên shop đã tồn tại"); });
        }

        Shop shop = shopRepo.findByUser_Id(userId).orElse(null);

        if (shop != null && shop.getVerifyStatus() == VerifyStatus.PENDING) {
            throw new IllegalStateException("Đơn đang chờ duyệt");
        }

        if (shop == null) {
            shop = new Shop();
            shop.setUser(user);
        }

        shop.setDisplayName(dto.getDisplayName());
        shop.setDescription(dto.getDescription());
        shop.setPickupAddress(dto.getPickupAddress());
        shop.setReturnAddress(dto.getReturnAddress());
        shop.setContactPhone(dto.getContactPhone());
        shop.setBankCode(dto.getBankCode());
        shop.setBankAccountNo(dto.getBankAccountNo());
        shop.setBankAccountName(dto.getBankAccountName());

        shop.setVerifyStatus(VerifyStatus.PENDING);
        shop.setVerifiedAt(null);
        shop.setVerifyBy(null);

        return shopRepo.save(shop);
    }

    /** Admin approve → đổi role user thành SELLER */
    public Shop approve(Long shopId, Long adminId) {
        Shop shop = shopRepo.findById(shopId)
                .orElseThrow(() -> new EntityNotFoundException("Shop not found: " + shopId));

        shop.setVerifyStatus(VerifyStatus.APPROVED);
        shop.setVerifiedAt(LocalDateTime.now());
        shop.setVerifyBy(adminId);

        Role seller = roleRepo.findByName("SELLER")
                .orElseThrow(() -> new EntityNotFoundException("Role SELLER not found"));
        shop.getUser().setRole(seller);

        return shop;
    }

    /** Admin reject (user có thể nộp lại sau) */
    public Shop reject(Long shopId, Long adminId) {
        Shop shop = shopRepo.findById(shopId)
                .orElseThrow(() -> new EntityNotFoundException("Shop not found: " + shopId));

        shop.setVerifyStatus(VerifyStatus.REJECTED);
        shop.setVerifiedAt(LocalDateTime.now());
        shop.setVerifyBy(adminId);
        return shop;
    }
}
