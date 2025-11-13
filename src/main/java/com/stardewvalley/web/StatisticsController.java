package com.stardewvalley.web;

import com.stardewvalley.repository.CalculatorResultDAO;
import com.stardewvalley.repository.UserDAO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import jakarta.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.util.HashMap;
import java.util.Map;

@Controller
@RequestMapping("/user")
public class StatisticsController {

    @Autowired
    private CalculatorResultDAO calculatorResultDAO;

    @Autowired
    private UserDAO userDAO;

    @GetMapping("/statistics")
    public String statistics(Model model, HttpSession session) {
        Object u = session.getAttribute("user");
        if (!(u instanceof com.stardewvalley.model.User)) {
            return "redirect:/login";
        }
        Integer userId = ((com.stardewvalley.model.User) u).getId();

        Map<String, Object> stats = new HashMap<>();
        long calcCount = calculatorResultDAO.countByUserId(userId);
        BigDecimal totalProfit = calculatorResultDAO.sumProfitByUserId(userId);
        BigDecimal avgProfitRate = calculatorResultDAO.avgProfitRateByUserId(userId);
        stats.put("calcCount", calcCount);
        stats.put("totalProfit", totalProfit);
        stats.put("avgProfitRate", avgProfitRate);
        stats.put("topItems", calculatorResultDAO.findTopProfitable(userId, 5));

        model.addAttribute("pageTitle", "数据统计");
        model.addAttribute("currentPage", "home");
        model.addAttribute("pageCss", "subpage");
        model.addAttribute("bodyClass", "theme-home");
        model.addAttribute("userStats", stats);
        return "user/statistics";
    }
}
