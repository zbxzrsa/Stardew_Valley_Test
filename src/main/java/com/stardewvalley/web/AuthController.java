package com.stardewvalley.web;

import com.stardewvalley.repository.UserDAO;
import com.stardewvalley.model.User;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.beans.factory.annotation.Autowired;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import java.util.regex.Pattern;

@Controller
public class AuthController {

    @Autowired
    private UserDAO userDAO;

    // 简单的校验规则（与原Servlet保持一致）
    private static final Pattern USERNAME_PATTERN = Pattern.compile("^[a-zA-Z0-9_]{3,20}$");
    private static final Pattern EMAIL_PATTERN = Pattern.compile("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$");
    private static final Pattern PASSWORD_PATTERN = Pattern.compile("^.{6,}$");

    @GetMapping("/login")
    public String loginPage(Model model) {
        model.addAttribute("pageTitle", "星露谷物语");
        model.addAttribute("pageCss", "auth");
        model.addAttribute("bodyClass", "theme-auth");
        return "login";
    }

    @GetMapping("/register")
    public String registerPage(Model model) {
        model.addAttribute("pageTitle", "星露谷物语");
        model.addAttribute("pageCss", "auth");
        model.addAttribute("bodyClass", "theme-auth");
        return "register";
    }

    @PostMapping("/login")
    public String doLogin(@RequestParam String username,
                          @RequestParam String password,
                          HttpServletRequest request,
                          Model model) {
        if (username == null || username.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            model.addAttribute("error", "用户名和密码不能为空");
            return "login";
        }

        // 支持用户名或邮箱登录
        User user = userDAO.findByUsername(username);
        if (user == null) {
            user = userDAO.findByEmail(username);
        }

        if (user == null) {
            model.addAttribute("error", "用户名或邮箱不存在");
            return "login";
        }

        if (!user.getPassword().equals(password)) {
            model.addAttribute("error", "密码错误");
            return "login";
        }

        if (user.getStatus() != null && user.getStatus() != 1) {
            model.addAttribute("error", "账户已被禁用，请联系管理员");
            return "login";
        }

        // 登录成功：设置会话并更新最后登录时间
        HttpSession session = request.getSession(true);
        session.setAttribute("user", user);
        userDAO.updateLastLogin(user.getId());

        // 登录后跳转首页
        return "redirect:/home";
    }

    @PostMapping("/register")
    public String doRegister(@RequestParam String username,
                             @RequestParam String email,
                             @RequestParam String password,
                             @RequestParam String confirmPassword,
                             @RequestParam(required = false) String farmName,
                             HttpServletRequest request,
                             Model model) {
        // 参数校验
        if (username == null || !USERNAME_PATTERN.matcher(username).matches()) {
            model.addAttribute("error", "用户名需为3-20位字母、数字或下划线");
            return "register";
        }
        if (email == null || !EMAIL_PATTERN.matcher(email).matches()) {
            model.addAttribute("error", "邮箱格式不正确");
            return "register";
        }
        if (password == null || !PASSWORD_PATTERN.matcher(password).matches()) {
            model.addAttribute("error", "密码长度至少为6位");
            return "register";
        }
        if (!password.equals(confirmPassword)) {
            model.addAttribute("error", "两次输入的密码不一致");
            return "register";
        }

        // 唯一性校验
        if (userDAO.findByUsername(username) != null) {
            model.addAttribute("error", "用户名已存在");
            return "register";
        }
        if (userDAO.findByEmail(email) != null) {
            model.addAttribute("error", "邮箱已被注册");
            return "register";
        }

        // 创建用户并插入数据库
        User newUser = new User();
        newUser.setUsername(username);
        newUser.setEmail(email);
        newUser.setPassword(password);
        newUser.setFarmName(farmName == null ? "" : farmName);
        newUser.setLevel(1);
        newUser.setExperience(0);
        newUser.setCoins(java.math.BigDecimal.valueOf(1000));
        newUser.setRole("user");
        newUser.setStatus(1);
        newUser.setCreatedAt(java.time.LocalDateTime.now());
        newUser.setUpdatedAt(java.time.LocalDateTime.now());

        Integer userId = userDAO.insert(newUser);
        if (userId == null) {
            model.addAttribute("error", "注册失败，请稍后重试");
            return "register";
        }
        newUser.setId(userId);

        // 自动登录并跳转首页
        HttpSession session = request.getSession(true);
        session.setAttribute("user", newUser);
        return "redirect:/home";
    }
}
