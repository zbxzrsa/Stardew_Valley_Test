package com.stardewvalley.web;

import com.stardewvalley.model.User;
import com.stardewvalley.repository.UserDAO;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class UserController {

    private final UserDAO userDAO;

    public UserController(UserDAO userDAO) { this.userDAO = userDAO; }

    @GetMapping("/user/profile")
    public String profile(HttpSession session, Model model) {
        Object u = session.getAttribute("user");
        if (!(u instanceof User)) {
            return "redirect:/login";
        }
        model.addAttribute("pageTitle", "个人资料");
        model.addAttribute("pageCss", "auth");
        model.addAttribute("bodyClass", "theme-auth");
        model.addAttribute("user", (User) u);
        return "user/profile";
    }

    @PostMapping("/user/profile")
    public String update(@RequestParam String email,
                         @RequestParam(required=false) String farmName,
                         HttpSession session,
                         Model model) {
        Object u = session.getAttribute("user");
        if (!(u instanceof User)) {
            return "redirect:/login";
        }
        User user = (User) u;
        user.setEmail(email);
        user.setFarmName(farmName == null ? "" : farmName);
        user.setUpdatedAt(java.time.LocalDateTime.now());
        userDAO.update(user);
        session.setAttribute("user", user);
        model.addAttribute("message", "资料已更新");
        return "user/profile";
    }
}
