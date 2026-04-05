package com.finance.dashboard.controller;

import com.finance.dashboard.dto.DashboardSummary;
import com.finance.dashboard.service.DashboardService;
import com.finance.dashboard.service.UserService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class DashboardController {

    private final DashboardService dashboardService;
    private final UserService userService;

    public DashboardController(DashboardService dashboardService, UserService userService) {
        this.dashboardService = dashboardService;
        this.userService = userService;
    }

    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        DashboardSummary summary = dashboardService.getSummary();
        model.addAttribute("summary", summary);
        model.addAttribute("userCount", userService.countUsers());
        return "dashboard";
    }
}
