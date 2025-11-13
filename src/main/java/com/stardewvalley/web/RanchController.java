package com.stardewvalley.web;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/ranch")
public class RanchController {

    @GetMapping("/breeding")
    public String breeding(Model model) {
        model.addAttribute("pageTitle", "牧场养殖");
        model.addAttribute("currentPage", "ranch");
        model.addAttribute("subPage", "ranch-breeding");
        model.addAttribute("pageCss", "subpage");
        model.addAttribute("bodyClass", "theme-ranch");
        return "ranch/breeding";
    }
}
