package fpt.group3.swp.config;

import fpt.group3.swp.service.CustomUserDetailsService;
import fpt.group3.swp.service.UserService;
import jakarta.servlet.DispatcherType;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpMethod;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.config.annotation.method.configuration.EnableMethodSecurity;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.AuthenticationSuccessHandler;
import org.springframework.session.security.web.authentication.SpringSessionRememberMeServices;

@Configuration
@EnableMethodSecurity(securedEnabled = true)
public class SecurityConfiguration {

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }

    @Bean
    public UserDetailsService userDetailsService(UserService userService) {
        return new CustomUserDetailsService(userService);
    }

    @Bean
    public AuthenticationSuccessHandler customSuccessHandler() {
        return new SuccessHandler();
    }

    @Bean
    public DaoAuthenticationProvider authProvider(
            PasswordEncoder passwordEncoder,
            UserDetailsService userDetailsService) {
        DaoAuthenticationProvider authProvider = new DaoAuthenticationProvider();

        // chỉ định service để load thông tin user
        authProvider.setUserDetailsService(userDetailsService);

        // chỉ định password encoder (BCrypt, scrypt, v.v.) de so sanh
        authProvider.setPasswordEncoder(passwordEncoder);

        // tuỳ chọn: hiển thị chi tiết lỗi khi user không tồn tại
        // mặc định = true => Spring sẽ ẩn lỗi UsernameNotFoundException và chỉ trả về
        // BadCredentialsException
        // nếu bạn set false => sẽ ném UsernameNotFoundException thật sự (ít an toàn
        // hơn)
        // authProvider.setHideUserNotFoundExceptions(false);

        return authProvider;
    }

    @Bean
    public SpringSessionRememberMeServices rememberMeServices() {
        SpringSessionRememberMeServices rememberMeServices = new SpringSessionRememberMeServices();
        rememberMeServices.setAlwaysRemember(true);

        return rememberMeServices;
    }

    @Bean
    SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http
                .authorizeHttpRequests(auth -> auth
                        // Static & core public
                        .dispatcherTypeMatchers(DispatcherType.FORWARD, DispatcherType.INCLUDE).permitAll()
                        .requestMatchers("/", "/login", "/register", "/register/**",
                                "/css/**", "/js/**", "/images/**", "/resources/**")
                        .permitAll()

                        // Product browsing
                        .requestMatchers(HttpMethod.GET, "/products", "/product/**").permitAll()

                        // Password recovery
                        .requestMatchers("/forgot-password", "/reset-password").permitAll()

                        // Seller signup
                        .requestMatchers(HttpMethod.GET, "/seller/register").permitAll()
                        .requestMatchers(HttpMethod.POST, "/seller/register").permitAll()
                        .requestMatchers(HttpMethod.POST, "/seller/register/save-draft").permitAll()

                        // Payment returns
                        .requestMatchers(HttpMethod.GET, "/payment/vnp-return", "/payment/vnpay-return").permitAll()
                        .requestMatchers(HttpMethod.GET, "/payment/vnp-ipn").permitAll()

                        // GHN public endpoints
                        .requestMatchers(HttpMethod.GET, "/shipping/ghn/provinces", "/shipping/ghn/districts",
                                "/shipping/ghn/wards")
                        .permitAll()
                        .requestMatchers(HttpMethod.POST, "/shipping/ghn/fee").permitAll()

                        // Account (USER)
                        .requestMatchers("/account/**", "/change-password").hasRole("USER")

                        // Cart & Order (USER)
                        .requestMatchers("/cart/**", "/checkout", "/order/**",
                                "/add-product-to-cart/**", "/add-product-from-view-detail", "buy-now", "/checkout/buynow")
                        .hasRole("USER")

                        // Seller area
                        .requestMatchers("/seller/**").hasRole("SELLER")

                        // Admin area
                        .requestMatchers("/admin/**").hasRole("ADMIN")

                        .anyRequest().authenticated())

                // Session
                .sessionManagement(s -> s
                        .sessionCreationPolicy(SessionCreationPolicy.ALWAYS)
                        .invalidSessionUrl("/logout?expired")
                        .maximumSessions(1)
                        .maxSessionsPreventsLogin(false))

                // Logout
                .logout(l -> l
                        .logoutUrl("/logout")
                        .logoutSuccessUrl("/login?logout")
                        .deleteCookies("JSESSIONID")
                        .invalidateHttpSession(true))

                // CSRF:
                .csrf(csrf -> csrf
                        // .ignoringRequestMatchers("/payment/vnp-ipn")
                        .disable() // nếu bạn muốn tắt toàn bộ
                )

                .rememberMe(r -> r.rememberMeServices(rememberMeServices()))

                .formLogin(f -> f
                        .loginPage("/login")
                        .failureUrl("/login?error")
                        .successHandler(customSuccessHandler())
                        .permitAll())
                .exceptionHandling(ex -> ex.accessDeniedPage("/access-deny"));

        return http.build();
    }

}