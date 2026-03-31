package com.student.agri.controller;

import com.student.agri.service.UserService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class AuthController {

    private final UserService userService;

    public AuthController(UserService userService) {
        this.userService = userService;
    }

    @GetMapping("/register")
    public String registerPage() {
        return "user/register";
    }

    @PostMapping("/register")
    public String doRegister(@RequestParam String username,
                             @RequestParam String password,
                             Model model) {
        boolean ok = userService.registerUser(username, password);
        if (!ok) {
            model.addAttribute("error", "用户名已存在");
            return "user/register";
        }
        // 注册成功后跳转登录页
        model.addAttribute("msg", "注册成功，请登录");
        return "user/login";
    }
}


