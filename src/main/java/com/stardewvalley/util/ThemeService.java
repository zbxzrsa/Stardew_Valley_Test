package com.stardewvalley.util;

import com.stardewvalley.model.ThemeConfig;

import jakarta.servlet.http.HttpServletRequest;
import java.util.HashMap;
import java.util.Map;

/**
 * 主题服务：为不同页面提供统一的主题配置，并注入到请求属性
 */
public class ThemeService {

    private static final Map<String, ThemeConfig> THEMES = new HashMap<>();

    static {
        // 首页主题
        THEMES.put("home", new ThemeConfig("home", "theme-home", "home", null));
        // 计算器主题
        THEMES.put("calculator", new ThemeConfig("calculator", "theme-calculator", "calculator", null));
        // 农场主题
        THEMES.put("farm", new ThemeConfig("farm", "theme-farm", "farm", null));
        // 注册/登录主题
        THEMES.put("auth", new ThemeConfig("auth", "theme-auth", "register", null));
        // 牧场养殖主题
        THEMES.put("ranch", new ThemeConfig("ranch", "theme-ranch", "ranch", null));
        // 论坛主题
        THEMES.put("forum", new ThemeConfig("forum", "theme-forum", "forum", null));
    }

    /**
     * 根据主题名应用主题到请求
     */
    public static void applyTheme(HttpServletRequest request, String themeName) {
        ThemeConfig config = THEMES.getOrDefault(themeName, THEMES.get("home"));
        request.setAttribute("bodyClass", config.getBodyClass());
        request.setAttribute("pageCss", config.getPageCss());
        if (config.getCustomCss() != null) {
            request.setAttribute("customCss", config.getCustomCss());
        }
    }

    /**
     * 设置常用的页面元信息（可选）
     */
    public static void applyMeta(HttpServletRequest request, String title, String subtitle, String description) {
        if (title != null) request.setAttribute("pageTitle", title);
        if (subtitle != null) request.setAttribute("pageSubtitle", subtitle);
        if (description != null) request.setAttribute("pageDescription", description);
    }
}