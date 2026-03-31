package com.student.agri.controller;

import com.student.agri.entity.User;
import java.security.Principal;
import java.util.List;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class AdminUserController {

    private final JdbcTemplate jdbcTemplate;

    public AdminUserController(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    @GetMapping("/admin/users")
    public String users(@RequestParam(required = false) String keyword, Model model) {
        String kw = keyword == null ? null : keyword.trim();
        String sql = """
            select id, username, role, enabled
            from user_table
            where (? is null or username like concat('%', ?, '%'))
            order by id desc
            """;
        List<User> list = jdbcTemplate.query(sql, (rs, rowNum) -> {
            User u = new User();
            u.setId(rs.getLong("id"));
            u.setUsername(rs.getString("username"));
            u.setRole(rs.getString("role"));
            u.setEnabled(rs.getBoolean("enabled"));
            return u;
        }, kw, kw);
        model.addAttribute("users", list);
        model.addAttribute("keyword", kw == null ? "" : kw);
        return "admin/users";
    }

    @PostMapping("/admin/users/{id}/disable")
    public String disable(@PathVariable Long id,
                          Principal principal,
                          RedirectAttributes redirectAttributes) {
        return setEnabled(id, false, principal, redirectAttributes);
    }

    @PostMapping("/admin/users/{id}/enable")
    public String enable(@PathVariable Long id,
                         Principal principal,
                         RedirectAttributes redirectAttributes) {
        return setEnabled(id, true, principal, redirectAttributes);
    }

    private String setEnabled(Long id,
                              boolean enabled,
                              Principal principal,
                              RedirectAttributes redirectAttributes) {
        if (id == null) {
            redirectAttributes.addFlashAttribute("error", "参数错误");
            return "redirect:/admin/users";
        }

        if (principal != null) {
            Long selfId = jdbcTemplate.queryForObject(
                "select id from user_table where username = ?",
                Long.class,
                principal.getName()
            );
            if (selfId != null && selfId.equals(id)) {
                redirectAttributes.addFlashAttribute("error", "不能操作当前登录账号");
                return "redirect:/admin/users";
            }
        }

        String role = jdbcTemplate.queryForObject(
            "select role from user_table where id = ?",
            String.class,
            id
        );
        if (role == null) {
            redirectAttributes.addFlashAttribute("error", "用户不存在");
            return "redirect:/admin/users";
        }
        if ("ROLE_ADMIN".equals(role)) {
            redirectAttributes.addFlashAttribute("error", "不能操作管理员账号");
            return "redirect:/admin/users";
        }

        int updated = jdbcTemplate.update(
            "update user_table set enabled = ? where id = ?",
            enabled ? 1 : 0,
            id
        );
        if (updated > 0) {
            redirectAttributes.addFlashAttribute("msg", enabled ? "已启用账号" : "已禁用账号");
        } else {
            redirectAttributes.addFlashAttribute("error", "操作失败");
        }
        return "redirect:/admin/users";
    }
}

