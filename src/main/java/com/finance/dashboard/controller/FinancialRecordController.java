package com.finance.dashboard.controller;

import com.finance.dashboard.model.FinancialRecord;
import com.finance.dashboard.model.User;
import com.finance.dashboard.service.FinancialRecordService;
import com.finance.dashboard.service.UserService;
import jakarta.validation.Valid;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequestMapping("/records")
public class FinancialRecordController {

    private final FinancialRecordService recordService;
    private final UserService userService;

    public FinancialRecordController(FinancialRecordService recordService, UserService userService) {
        this.recordService = recordService;
        this.userService = userService;
    }

    @GetMapping
    public String listRecords(@RequestParam(required = false) String type,
                              @RequestParam(required = false) String category,
                              Model model) {
        List<FinancialRecord> records;

        if (type != null && !type.isEmpty()) {
            records = recordService.findByType(type);
        } else if (category != null && !category.isEmpty()) {
            records = recordService.findByCategory(category);
        } else {
            records = recordService.findAll();
        }

        model.addAttribute("records", records);
        model.addAttribute("categories", recordService.findAllCategories());
        model.addAttribute("selectedType", type);
        model.addAttribute("selectedCategory", category);
        return "records";
    }

    @GetMapping("/new")
    public String showCreateForm(Model model) {
        model.addAttribute("record", new FinancialRecord());
        model.addAttribute("categories", recordService.findAllCategories());
        model.addAttribute("isEdit", false);
        return "record-form";
    }

    @PostMapping("/new")
    public String createRecord(@Valid @ModelAttribute("record") FinancialRecord record,
                               BindingResult result,
                               Authentication authentication,
                               Model model,
                               RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            model.addAttribute("categories", recordService.findAllCategories());
            model.addAttribute("isEdit", false);
            return "record-form";
        }

        User currentUser = userService.findByUsername(authentication.getName())
                .orElseThrow(() -> new RuntimeException("Current user not found"));
        recordService.create(record, currentUser);
        redirectAttributes.addFlashAttribute("successMessage", "Record created successfully!");
        return "redirect:/records";
    }

    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Long id, Model model, RedirectAttributes redirectAttributes) {
        return recordService.findById(id)
                .map(record -> {
                    model.addAttribute("record", record);
                    model.addAttribute("categories", recordService.findAllCategories());
                    model.addAttribute("isEdit", true);
                    return "record-form";
                })
                .orElseGet(() -> {
                    redirectAttributes.addFlashAttribute("errorMessage", "Record not found.");
                    return "redirect:/records";
                });
    }

    @PostMapping("/edit/{id}")
    public String updateRecord(@PathVariable Long id,
                               @Valid @ModelAttribute("record") FinancialRecord record,
                               BindingResult result,
                               Model model,
                               RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            model.addAttribute("categories", recordService.findAllCategories());
            model.addAttribute("isEdit", true);
            return "record-form";
        }

        recordService.update(id, record);
        redirectAttributes.addFlashAttribute("successMessage", "Record updated successfully!");
        return "redirect:/records";
    }

    @PostMapping("/delete/{id}")
    public String deleteRecord(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            recordService.delete(id);
            redirectAttributes.addFlashAttribute("successMessage", "Record deleted successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Failed to delete record.");
        }
        return "redirect:/records";
    }
}
