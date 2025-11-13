package com.stardewvalley.web;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.stream.Collectors;

@Controller
public class GuideController {

    private static final List<String> GUIDES = List.of(
            "春季作物规划：草莓与土豆收益对比",
            "夏季高收益：杨桃与蓝莓种植策略",
            "秋季经济：蔓越莓周目安排",
            "动物养殖：鸡与牛的性价比分析",
            "社区中心礼包快速完成路线",
            "新手入门：第一年资金与体力分配",
            "矿洞攻略：层数推进与装备选择",
            "礼物偏好：村民关系提升速查表"
    );

    @GetMapping("/guides")
    public String guides(Model model) {
        model.addAttribute("pageTitle", "游戏攻略");
        model.addAttribute("pageCss", "wiki");
        model.addAttribute("currentPage", "wiki");
        model.addAttribute("guides", GUIDES);
        return "guides";
    }

    @GetMapping("/guides/search")
    public String search(@RequestParam(name = "q", required = false) String q, Model model) {
        List<String> results;
        if (q == null || q.trim().isEmpty()) {
            results = new ArrayList<>(GUIDES);
        } else {
            final String needle = q.toLowerCase(Locale.ROOT);
            results = GUIDES.stream()
                    .filter(s -> s.toLowerCase(Locale.ROOT).contains(needle))
                    .collect(Collectors.toList());
        }
        model.addAttribute("pageTitle", "攻略搜索");
        model.addAttribute("pageCss", "wiki");
        model.addAttribute("currentPage", "wiki");
        model.addAttribute("q", q);
        model.addAttribute("guides", results);
        return "guides";
    }
}
