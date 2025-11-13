package com.stardewvalley.service;

import com.stardewvalley.repository.UserCropDAO;
import com.stardewvalley.repository.UserAnimalDAO;
import com.stardewvalley.repository.CalculatorResultDAO;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;

@Service
public class FarmStatsService {
    private final UserCropDAO userCropDAO;
    private final UserAnimalDAO userAnimalDAO;
    private final CalculatorResultDAO calculatorResultDAO;

    public FarmStatsService(UserCropDAO userCropDAO,
                            UserAnimalDAO userAnimalDAO,
                            CalculatorResultDAO calculatorResultDAO) {
        this.userCropDAO = userCropDAO;
        this.userAnimalDAO = userAnimalDAO;
        this.calculatorResultDAO = calculatorResultDAO;
    }

    public Map<String, Object> getFarmStats(Integer userId) {
        Map<String, Object> stats = new HashMap<>();
        long cropCount = userId != null ? userCropDAO.countByUserId(userId) : 0;
        long animalCount = userId != null ? userAnimalDAO.countByUserId(userId) : 0;
        long calcCount = userId != null ? calculatorResultDAO.countByUserId(userId) : 0;
        stats.put("totalCrops", cropCount);
        stats.put("totalAnimals", animalCount);
        stats.put("totalCalculations", calcCount);
        stats.put("totalCoins", 0);
        stats.put("totalCropPlants", cropCount);
        stats.put("totalCropHarvests", 0);
        stats.put("totalCropProfit", 0);
        stats.put("totalAnimalPurchases", animalCount);
        stats.put("totalAnimalPets", 0);
        stats.put("totalAnimalProfit", 0);
        stats.put("totalCropCalculations", 0);
        stats.put("totalAnimalCalculations", 0);
        return stats;
    }
}

