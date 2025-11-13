package com.stardewvalley.web;

import com.stardewvalley.model.User;
import com.stardewvalley.model.UserBinding;
import com.stardewvalley.repository.UserBindingDAO;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import java.time.LocalDateTime;

@Controller
public class AccountController {

    private final UserBindingDAO userBindingDAO;

    public AccountController(UserBindingDAO userBindingDAO) {
        this.userBindingDAO = userBindingDAO;
    }

    @GetMapping("/account/bind-save")
    public String page(Model model) {
        model.addAttribute("pageTitle", "绑定游戏存档");
        model.addAttribute("pageCss", "home");
        model.addAttribute("bodyClass", "theme-home");
        return "account/bind-save";
    }

    @PostMapping("/account/bind-save/local")
    public String bindLocal(@RequestParam("saveFile") MultipartFile file,
                            HttpSession session,
                            Model model) {
        Object u = session.getAttribute("user");
        if (!(u instanceof User)) {
            return "redirect:/login";
        }
        String saveName = file != null ? file.getOriginalFilename() : "unknown";
        User user = (User) u;
        UserBinding b = new UserBinding();
        b.setUserId(user.getId());
        b.setSteamId(null);
        b.setSaveName(saveName);
        b.setCreatedAt(LocalDateTime.now());
        b.setUpdatedAt(LocalDateTime.now());
        userBindingDAO.insert(b);
        model.addAttribute("message", "绑定成功：" + saveName);
        return "account/bind-save";
    }
}
