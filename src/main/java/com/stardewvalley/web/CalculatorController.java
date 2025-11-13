package com.stardewvalley.web;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/calculator")
public class CalculatorController {

    @GetMapping
    public String index(Model model) {
        model.addAttribute("pageTitle", "收益计算器");
        model.addAttribute("currentPage", "calculator");
        model.addAttribute("pageCss", "subpage");
        model.addAttribute("bodyClass", "theme-calculator");
        return "calculator/index";
    }

    @GetMapping("/crop")
    public String crop(Model model) {
        model.addAttribute("pageTitle", "星露谷物语");
        model.addAttribute("currentPage", "calculator");
        model.addAttribute("pageCss", "subpage");
        model.addAttribute("bodyClass", "theme-calculator");
        return "calculator/crop";
    }

    @GetMapping("/animal")
    public String animal(Model model) {
        model.addAttribute("pageTitle", "星露谷物语");
        model.addAttribute("currentPage", "calculator");
        model.addAttribute("pageCss", "subpage");
        model.addAttribute("bodyClass", "theme-calculator");
        return "calculator/animal";
    }
}
