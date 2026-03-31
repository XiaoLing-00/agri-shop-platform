package com.student.agri.controller;

import com.student.agri.entity.CartItemView;
import com.student.agri.service.CartService;
import java.security.Principal;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
public class CartController {

    private final CartService cartService;

    public CartController(CartService cartService) {
        this.cartService = cartService;
    }

    @GetMapping("/cart")
    public String cartPage(Principal principal, Model model) {
        if (principal != null) {
            List<CartItemView> items = cartService.listCart(principal.getName());
            model.addAttribute("cartItems", items);
            // 计算总价
            model.addAttribute("totalAmount",
                items.stream()
                    .map(i -> i.getPrice().multiply(java.math.BigDecimal.valueOf(i.getQuantity())))
                    .reduce(java.math.BigDecimal.ZERO, java.math.BigDecimal::add)
            );
        }
        return "user/cart";
    }

    @PostMapping("/cart/update")
    public String updateQuantity(@RequestParam Long productId,
                                 @RequestParam String op,
                                 Principal principal) {
        if (principal == null) {
            return "redirect:/login";
        }
        int delta = "inc".equals(op) ? 1 : -1;
        cartService.changeQuantity(principal.getName(), productId, delta);
        return "redirect:/cart";
    }

    @PostMapping("/cart/remove")
    public String removeItem(@RequestParam Long productId, Principal principal) {
        if (principal == null) {
            return "redirect:/login";
        }
        cartService.removeItem(principal.getName(), productId);
        return "redirect:/cart";
    }

    @PostMapping("/cart/checkout")
    public String checkout(@RequestParam String address, Principal principal, Model model) {
        if (principal == null) {
            return "redirect:/login";
        }
        Long orderId = cartService.checkout(principal.getName(), address);
        model.addAttribute("orderId", orderId);
        model.addAttribute("message", "下单成功，订单号：" + orderId + "，状态：待支付");
        return "user/cart";
    }

    @PostMapping("/cart/add")
    @ResponseBody
    public Map<String, Object> addToCart(@RequestParam Long productId,
                                         @RequestParam(defaultValue = "1") int quantity,
                                         Principal principal) {
        Map<String, Object> resp = new HashMap<>();
        if (principal == null) {
            resp.put("success", false);
            resp.put("message", "未登录");
            return resp;
        }
        cartService.addToCart(principal.getName(), productId, quantity);
        resp.put("success", true);
        resp.put("message", "添加成功");
        return resp;
    }
}


