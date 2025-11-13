package com.stardewvalley.web;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class PageController {

    @GetMapping("/background")
    public String background() { return "pages/background"; }

    @GetMapping("/features")
    public String features() { return "pages/features"; }

    @GetMapping("/news")
    public String news() { return "pages/news"; }

    @GetMapping("/farming")
    public String farming() { return "pages/farming"; }

    @GetMapping("/breeding")
    public String breeding() { return "pages/breeding"; }

    @GetMapping("/housing")
    public String housing() { return "pages/housing"; }

    @GetMapping("/villagers")
    public String villagers() { return "pages/villagers"; }

    @GetMapping("/gifts")
    public String gifts() { return "pages/gifts"; }

    @GetMapping("/calendar")
    public String calendar() { return "pages/calendar"; }

    @GetMapping("/mining")
    public String mining() { return "pages/mining"; }

    @GetMapping("/combat")
    public String combat() { return "pages/combat"; }

    @GetMapping("/wiki")
    public String wiki() { return "pages/wiki"; }

    @GetMapping("/bundles")
    public String bundles() { return "pages/bundles"; }

    @GetMapping("/shops")
    public String shops() { return "pages/shops"; }

    @GetMapping("/tasks")
    public String tasks() { return "pages/tasks"; }

    @GetMapping("/community")
    public String community() { return "pages/community"; }

    @GetMapping("/map")
    public String map() { return "pages/map"; }

    @GetMapping("/crafting")
    public String crafting() { return "pages/crafting"; }

    @GetMapping("/achievements")
    public String achievements() { return "pages/achievements"; }
}
