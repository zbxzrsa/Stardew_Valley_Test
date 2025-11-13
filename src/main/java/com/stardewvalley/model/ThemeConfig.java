package com.stardewvalley.model;

/**
 * 页面主题配置模型，用于为每个页面提供独立主题样式
 */
public class ThemeConfig {
    private String name;
    private String bodyClass;
    private String pageCss; // 对应 mainLayout 的 pageCss
    private String customCss; // 可选附加CSS

    public ThemeConfig() {}

    public ThemeConfig(String name, String bodyClass, String pageCss, String customCss) {
        this.name = name;
        this.bodyClass = bodyClass;
        this.pageCss = pageCss;
        this.customCss = customCss;
    }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getBodyClass() { return bodyClass; }
    public void setBodyClass(String bodyClass) { this.bodyClass = bodyClass; }

    public String getPageCss() { return pageCss; }
    public void setPageCss(String pageCss) { this.pageCss = pageCss; }

    public String getCustomCss() { return customCss; }
    public void setCustomCss(String customCss) { this.customCss = customCss; }
}