package com.stardewvalley.web;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.beans.factory.annotation.Autowired;
import jakarta.servlet.http.HttpSession;
import com.stardewvalley.service.FarmStatsService;

@Controller
@RequestMapping("/farm")
public class FarmController {

    @Autowired
    private FarmStatsService farmStatsService;

    @GetMapping("/dashboard")
    public String dashboard(Model model, HttpSession session) {
        Object u = session.getAttribute("user");
        if (!(u instanceof com.stardewvalley.model.User)) {
            return "redirect:/login";
        }
        model.addAttribute("pageTitle", "星露谷物语");
        model.addAttribute("currentPage", "farm");
        Integer userId = ((com.stardewvalley.model.User) u).getId();
        model.addAttribute("farmStats", farmStatsService.getFarmStats(userId));
        model.addAttribute("currentSeason", "春季");
        return "farm/dashboard";
    }
}
