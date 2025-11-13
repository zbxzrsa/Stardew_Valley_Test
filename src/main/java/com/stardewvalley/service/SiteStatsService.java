package com.stardewvalley.service;

import com.stardewvalley.repository.UserDAO;
import com.stardewvalley.repository.CalculatorResultDAO;
import com.stardewvalley.repository.CropDAO;
import com.stardewvalley.repository.AnimalDAO;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;

@Service
public class SiteStatsService {

    private final UserDAO userDAO;
    private final CalculatorResultDAO calculatorResultDAO;
    private final CropDAO cropDAO;
    private final AnimalDAO animalDAO;

    public SiteStatsService(UserDAO userDAO,
                            CalculatorResultDAO calculatorResultDAO,
                            CropDAO cropDAO,
                            AnimalDAO animalDAO) {
        this.userDAO = userDAO;
        this.calculatorResultDAO = calculatorResultDAO;
        this.cropDAO = cropDAO;
        this.animalDAO = animalDAO;
    }

    public Map<String, Long> getSiteStats() {
        Map<String, Long> stats = new HashMap<>();
        stats.put("totalUsers", userDAO.count());
        stats.put("totalCalculations", calculatorResultDAO.count());
        stats.put("totalCrops", cropDAO.count());
        stats.put("totalAnimals", animalDAO.count());
        return stats;
    }
}

