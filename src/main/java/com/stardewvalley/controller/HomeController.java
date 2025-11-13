package com.stardewvalley.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.beans.factory.annotation.Autowired;
import com.stardewvalley.service.SiteStatsService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

@Controller
public class HomeController {

    @Autowired
    private SiteStatsService siteStatsService;

    private static final Logger log = LoggerFactory.getLogger(HomeController.class);

    @GetMapping({"/home"})
    public String home(Model model) {
        log.debug("Handling GET /home");
        model.addAttribute("pageTitle", "星露谷物语");
        model.addAttribute("bodyClass", "theme-home");
        model.addAttribute("siteStats", siteStatsService.getSiteStats());
        return "home";
    }

    @GetMapping("/forum")
    public String forum(Model model) {
        log.debug("Handling GET /forum");
        model.addAttribute("pageTitle", "游戏论坛");
        model.addAttribute("pageCss", "forum");
        model.addAttribute("bodyClass", "theme-forum");
        return "forum";
    }

    
}
