package com.student.agri.config;

import javax.sql.DataSource;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.Customizer;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.crypto.factory.PasswordEncoderFactories;
import org.springframework.security.provisioning.JdbcUserDetailsManager;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;

@Configuration
@EnableWebSecurity
public class SecurityConfig {

    @Bean
    public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {
        http
            .authorizeHttpRequests(auth -> auth
                .requestMatchers("/", "/login", "/register",
                    "/css/**", "/js/**", "/images/**", "/map/**",
                    "/api/products/**")
                .permitAll()
                .requestMatchers("/seller/**").hasRole("SELLER")
                .requestMatchers("/admin/**", "/api/admin/**").hasRole("ADMIN")
                .anyRequest().authenticated()
            )
            .formLogin(form -> form
                .loginPage("/login")
                // 登录成功后一律回首页，避免被 /sw.js 这类请求干扰 SavedRequest
                .defaultSuccessUrl("/", true)
                .permitAll()
            )
            .logout(Customizer.withDefaults())
            .csrf(csrf -> csrf.disable());
        return http.build();
    }

    @Bean
    public UserDetailsService userDetailsService(DataSource dataSource) {
        JdbcUserDetailsManager manager = new JdbcUserDetailsManager(dataSource);
        manager.setUsersByUsernameQuery(
            "select username, password, enabled from user_table where username = ?");
        manager.setAuthoritiesByUsernameQuery(
            "select username, role as authority from user_table where username = ?");
        return manager;
    }

    @Bean
    public PasswordEncoder passwordEncoder() {
        // 使用委托密码编码器，支持 {noop}123456 这种格式，便于和数据库中的演示数据兼容
        return PasswordEncoderFactories.createDelegatingPasswordEncoder();
    }
}


