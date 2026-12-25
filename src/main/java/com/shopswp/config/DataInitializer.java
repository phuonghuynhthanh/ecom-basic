package com.shopswp.config;

import com.shopswp.common.*;
import com.shopswp.domain.*;
import com.shopswp.reposirory.*;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.*;

/** Creates deterministic, presentation-ready data for a fresh local database. */
@Component
public class DataInitializer implements CommandLineRunner {
    private final RoleRepository roles;
    private final UserRepository users;
    private final ShopRepository shops;
    private final ProductRepository products;
    private final CategoryRepository categories;
    private final OrderRepo orders;
    private final OrderItemRepository orderItems;
    private final ProductReviewRepository reviews;
    private final CartRepo carts;
    private final CartDetailRepo cartDetails;
    private final PasswordEncoder passwordEncoder;

    public DataInitializer(RoleRepository roles, UserRepository users, ShopRepository shops,
                           ProductRepository products, CategoryRepository categories, OrderRepo orders, OrderItemRepository orderItems,
                           ProductReviewRepository reviews, CartRepo carts, CartDetailRepo cartDetails,
                           PasswordEncoder passwordEncoder) {
        this.roles = roles; this.users = users; this.shops = shops; this.products = products;
        this.categories = categories; this.orders = orders; this.orderItems = orderItems; this.reviews = reviews;
        this.carts = carts; this.cartDetails = cartDetails; this.passwordEncoder = passwordEncoder;
    }

    @Override
    @Transactional
    public void run(String... args) {
        Role adminRole = role("ADMIN", "Quản trị hệ thống");
        Role sellerRole = role("SELLER", "Chủ cửa hàng");
        Role userRole = role("USER", "Khách hàng");

        User admin = user("admin@shopswp.local", "Quản trị viên", "Admin", adminRole,
                "0900000001", "Hoàn Kiếm, Hà Nội");
        User sellerOne = user("seller1@shopswp.local", "Nguyễn Minh Anh", "Minh Anh", sellerRole,
                "0900000002", "Cầu Giấy, Hà Nội");
        User sellerTwo = user("seller2@shopswp.local", "Trần Quốc Bảo", "Quốc Bảo", sellerRole,
                "0900000003", "Hải Châu, Đà Nẵng");
        User sellerThree = user("seller3@shopswp.local", "Lê Thu Hà", "Thu Hà", sellerRole,
                "0900000004", "Quận 3, TP. Hồ Chí Minh");
        User buyer = user("customer@shopswp.local", "Phạm Gia Hân", "Gia Hân", userRole,
                "0900000005", "Thanh Xuân, Hà Nội");
        User buyerTwo = user("customer2@shopswp.local", "Vũ Đức Long", "Đức Long", userRole,
                "0900000006", "Nam Từ Liêm, Hà Nội");

        List<Category> categoryList = seedCategories();
        Shop tech = shop(sellerOne, "TechZone", "Laptop cho học tập, làm việc và chơi game.", VerifyStatus.APPROVED, admin.getId());
        Shop home = shop(sellerTwo, "Sân Chơi", "Áo raglan, áo jersey và đồ mặc khi vận động.", VerifyStatus.APPROVED, admin.getId());
        Shop fashion = shop(sellerThree, "Mộc Nhiên", "Áo thun trơn, dễ phối, mặc hằng ngày.", VerifyStatus.APPROVED, admin.getId());
        shop(user("seller-pending@shopswp.local", "Đặng Khánh Linh", "Khánh Linh", sellerRole, "0900000007", "Ba Đình, Hà Nội"),
                "Linh Handmade", "Túi và phụ kiện làm tay.", VerifyStatus.PENDING, null);

        List<Product> demoProducts = new ArrayList<>();
        demoProducts.addAll(productsFor(tech, categoryList.get(0), List.of(
                new DemoProduct("MacBook Air M3 13 inch", "Laptop mỏng nhẹ, pin dài cho học tập và lập trình.", 28_990_000, "Bản 8 GB / 256 GB", "laptop/apple-01.png"),
                new DemoProduct("ASUS ROG Zephyrus G14", "Laptop chơi game 14 inch, màn hình 120 Hz.", 34_990_000, "Bản 16 GB / 512 GB", "laptop/asus-01.png"),
                new DemoProduct("Dell Inspiron 14 Plus", "Laptop văn phòng, vỏ kim loại.", 24_990_000, "Bản 16 GB / 512 GB", "laptop/dell-01.png"),
                new DemoProduct("Lenovo Yoga Slim 7", "Laptop mỏng, màn hình sắc nét.", 22_990_000, "Bản 16 GB / 512 GB", "laptop/lenovo-01.png"),
                new DemoProduct("ASUS Vivobook S 14", "Laptop phổ thông, nhiều cổng kết nối.", 19_990_000, "Bản 8 GB / 512 GB", "laptop/asus-02.png"),
                new DemoProduct("LG Gram 16", "Laptop 16 inch nặng 1,2 kg.", 31_990_000, "Bản 16 GB / 512 GB", "laptop/lg-01.png"))));
        demoProducts.addAll(productsFor(home, categoryList.get(1), List.of(
                new DemoProduct("Áo thun raglan nâu", "Tay raglan màu kem, viền nâu, cotton 250 gsm.", 320_000, "Size M", "1/9b180d9c-cb0a-4e3f-a8fe-8de3c5348e3a.webp", "1/d2f7439c-e85d-4737-bb66-42f7b618059e.webp"),
                new DemoProduct("Áo thun raglan hồng đen", "Thân đen, tay hồng, form rộng.", 320_000, "Size M", "1/88d6b9b4-4010-4e4c-b462-20402a8ddc24.webp"),
                new DemoProduct("Áo thun dây rút kem đen", "Gấu áo có dây rút, tay đen.", 350_000, "Size M", "1/f4820737-9693-4235-ac72-82624cc1d66c.webp", "1/dfe47c2d-0bfb-4cc7-8b10-97b21400ceef.webp"),
                new DemoProduct("Áo jersey số 84", "Áo lưới thể thao in số 84.", 390_000, "Size L", "1/ba950d48-7508-462c-9646-2605c431e5ac.webp"))));
        demoProducts.addAll(productsFor(fashion, categoryList.get(2), List.of(
                new DemoProduct("Áo thun trơn đen", "Cotton dày, cổ tròn, form rộng.", 250_000, "Size M", "1/75a3ecce-f971-41c5-ac6c-d59cf5c82518.webp", "1/0ac95bd4-8e11-4d1d-b558-16bf3172a04e.webp"),
                new DemoProduct("Áo thun trơn kem", "Cotton dày, màu kem, form rộng.", 250_000, "Size M", "1/c78a7cd2-5273-43e2-8814-bc017525ff4c.webp", "1/37d585b6-67fb-4e8a-b64a-377c0b16a62e.webp"),
                new DemoProduct("Áo thun viền chỉ trắng", "Nền đen, hai đường viền dọc thân.", 290_000, "Size L", "1/62d3f33b-68b3-4978-b3e2-481931074ba7.webp"),
                new DemoProduct("Áo thun in lưng", "Nền đen, chữ in ở lưng.", 290_000, "Size L", "1/6d2683c7-259c-4816-a780-56824feb6ba7.webp"))));

        if (orders.count() == 0 && demoProducts.size() >= 6) {
            Order completed = order(buyer, OrderStatus.PAID, PaymentMethod.VNPAY, LocalDate.now().minusDays(2));
            OrderItem first = orderItem(completed, demoProducts.get(0), 1, OrderItemStatus.CONFIRMED);
            orderItem(completed, demoProducts.get(3), 2, OrderItemStatus.CONFIRMED);
            review(buyer, tech, demoProducts.get(0), first, 5, "Máy nhẹ, pin dùng cả ngày, đóng gói cẩn thận.");
            Order pending = order(buyerTwo, OrderStatus.PENDING_CONFIRM, PaymentMethod.COD, LocalDate.now().minusDays(1));
            orderItem(pending, demoProducts.get(1), 1, OrderItemStatus.PENDING);
            orderItem(pending, demoProducts.get(5), 1, OrderItemStatus.PENDING);
        }
        if (carts.findByUser_Id(buyer.getId()).isEmpty() && demoProducts.size() >= 3) {
            Cart cart = new Cart(); cart.setUser(buyer); cart = carts.save(cart);
            addCartItem(cart, demoProducts.get(1), 1);
            addCartItem(cart, demoProducts.get(2), 2);
        }
    }

    private Role role(String name, String description) {
        return roles.findByName(name).orElseGet(() -> { Role r = new Role(); r.setName(name); r.setDescription(description); return roles.save(r); });
    }
    private User user(String email, String fullName, String firstName, Role role, String phone, String address) {
        User existing = users.findByEmail(email); if (existing != null) return existing;
        User u = new User(); u.setEmail(email); u.setPassword(passwordEncoder.encode("Demo@123"));
        u.setFullName(fullName); u.setFirstName(firstName); u.setLastName(""); u.setPhone(phone); u.setAddress(address); u.setRole(role); u.setStatus(Status.ACTIVE);
        return users.save(u);
    }
    private List<Category> seedCategories() {
        String[] names = {"Laptop", "Đồ thể thao", "Áo thun"}; List<Category> result = new ArrayList<>();
        for (int i = 0; i < names.length; i++) { long id = i + 1L; String name = names[i]; result.add(categories.findById(id).orElseGet(() -> { Category c = new Category(); c.setId(id); c.setName(name); c.setParentId(0); return categories.save(c); })); }
        return result;
    }
    private Shop shop(User user, String name, String description, VerifyStatus status, Long verifiedBy) {
        return shops.findAll().stream().filter(s -> s.getUser().getId() == user.getId()).findFirst().orElseGet(() -> {
            Shop s = new Shop(); s.setUser(user); s.setDisplayName(name); s.setDescription(description); s.setVerifyStatus(status); s.setVerifyBy(verifiedBy); s.setVerifiedAt(status == VerifyStatus.APPROVED ? LocalDateTime.now().minusDays(7) : null);
            s.setPickupAddress(user.getAddress()); s.setReturnAddress(user.getAddress()); s.setContactPhone(user.getPhone()); s.setBankCode("VCB"); s.setBankAccountNo("1234567890"); s.setBankAccountName(user.getFullName()); s.setRatingAvg(4.8); return shops.save(s);
        });
    }
    private record DemoProduct(String name, String description, int price, String variant, String... images) {}

    private List<Product> productsFor(Shop shop, Category category, List<DemoProduct> samples) {
        List<Product> result = products.findAllByShop_IdAndDeletedFalseOrderByUpdatedAtDesc(shop.getId());
        if (!result.isEmpty()) return result;
        for (DemoProduct d : samples) {
            List<String> images = Arrays.stream(d.images()).map(i -> "products/" + i).toList();
            Product p = new Product();
            p.setShop(shop); p.setName(d.name()); p.setDescription(d.description());
            p.setPrice((double) d.price()); p.setPriceMin(p.getPrice()); p.setPriceMax(p.getPrice());
            p.setImageUrl(images.get(0)); p.setImageUrls(new ArrayList<>(images));
            p.setStatus(Status.ACTIVE); p.setDeleted(false); p.setHasVariants(true); p.setCategories(new HashSet<>(Set.of(category)));
            ProductVariant v = new ProductVariant();
            v.setProduct(p); v.setName(d.variant()); v.setPrice(p.getPrice()); v.setImageUrl(p.getImageUrl());
            p.setVariants(new ArrayList<>(List.of(v)));
            result.add(products.save(p));
        }
        return result;
    }
    private Order order(User user, OrderStatus status, PaymentMethod payment, LocalDate date) { Order o = new Order(); o.setUser(user); o.setOrderStatus(status); o.setPaymentMethod(payment); o.setItemsTotal(0); o.setShippingFee(30000); o.setTotalAmount(30000); o.setReceiverName(user.getFullName()); o.setReceiverPhone(user.getPhone()); o.setReceiverAddress(user.getAddress()); o.setReceiverProvince("Hà Nội"); o.setReceiverDistrict("Cầu Giấy"); o.setReceiverWard("Dịch Vọng"); o.setCreatedAt(date); return orders.save(o); }
    private OrderItem orderItem(Order order, Product product, int quantity, OrderItemStatus status) { int price = product.getPrice().intValue(); OrderItem item = new OrderItem(); item.setOrder(order); item.setProduct(product); item.setShop(product.getShop()); item.setQuantity(quantity); item.setUnitPrice(price); item.setTotalPrice(price * quantity); item.setStatus(status); OrderItem saved = orderItems.save(item); order.setItemsTotal(order.getItemsTotal() + saved.getTotalPrice()); order.setTotalAmount(order.getItemsTotal() + order.getShippingFee()); orders.save(order); return saved; }
    private void review(User user, Shop shop, Product product, OrderItem item, int rating, String comment) { if (reviews.existsByOrderItem_Id(item.getId())) return; ProductReview r = new ProductReview(); r.setUser(user); r.setShop(shop); r.setProduct(product); r.setOrderItem(item); r.setRating(rating); r.setTitle("Trải nghiệm tốt"); r.setComment(comment); r.setVisible(true); r.setDeleted(false); r.setCreatedAt(LocalDate.now().minusDays(1)); reviews.save(r); }
    private void addCartItem(Cart cart, Product product, int quantity) { CartDetail d = new CartDetail(); d.setCart(cart); d.setProduct(product); d.setVariant(product.getVariants().isEmpty() ? null : product.getVariants().get(0)); d.setPrice(product.getPrice()); d.setQuantity(quantity); cartDetails.save(d); }
}
