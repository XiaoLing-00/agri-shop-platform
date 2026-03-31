package com.student.agri.service.impl;

import com.student.agri.service.UserService;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

@Service
public class UserServiceImpl implements UserService {

    private final JdbcTemplate jdbcTemplate;
    private final PasswordEncoder passwordEncoder;

    public UserServiceImpl(JdbcTemplate jdbcTemplate, PasswordEncoder passwordEncoder) {
        this.jdbcTemplate = jdbcTemplate;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    public boolean registerUser(String username, String rawPassword) {
        // 检查是否已存在
        try {
            Integer count = jdbcTemplate.queryForObject(
                "select count(1) from user_table where username = ?",
                Integer.class,
                username
            );
            if (count != null && count > 0) {
                return false;
            }
        } catch (EmptyResultDataAccessException ignored) {
        }

        String encoded = passwordEncoder.encode(rawPassword);
        jdbcTemplate.update(
            "insert into user_table(username, password, role, enabled) values(?,?,?,1)",
            username, encoded, "ROLE_USER"
        );
        return true;
    }
}


