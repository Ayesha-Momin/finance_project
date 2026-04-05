package com.finance.dashboard.controller;

import com.finance.dashboard.model.User;
import com.finance.dashboard.service.UserService;
import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/users")
public class UserController {

    private final UserService userService;

    public UserController(UserService userService) {
        this.userService = userService;
    }

    @GetMapping
    public String listUsers(Model model) {
        model.addAttribute("users", userService.findAll());
        return "users";
    }

    @GetMapping("/new")
    public String showCreateForm(Model model) {
        model.addAttribute("user", new User());
        model.addAttribute("roles", userService.findAllRoles());
        model.addAttribute("isEdit", false);
        return "user-form";
    }

    @PostMapping("/new")
    public String createUser(@Valid @ModelAttribute("user") User user,
                             BindingResult result,
                             @RequestParam("roleId") Long roleId,
                             Model model,
                             RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            model.addAttribute("roles", userService.findAllRoles());
            model.addAttribute("isEdit", false);
            return "user-form";
        }

        try {
            userService.createUser(user, roleId);
            redirectAttributes.addFlashAttribute("successMessage", "User created successfully!");
            return "redirect:/users";
        } catch (IllegalArgumentException e) {
            model.addAttribute("errorMessage", e.getMessage());
            model.addAttribute("roles", userService.findAllRoles());
            model.addAttribute("isEdit", false);
            return "user-form";
        }
    }

    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Long id, Model model, RedirectAttributes redirectAttributes) {
        return userService.findById(id)
                .map(user -> {
                    model.addAttribute("user", user);
                    model.addAttribute("roles", userService.findAllRoles());
                    model.addAttribute("isEdit", true);
                    return "user-form";
                })
                .orElseGet(() -> {
                    redirectAttributes.addFlashAttribute("errorMessage", "User not found.");
                    return "redirect:/users";
                });
    }

    @PostMapping("/edit/{id}")
    public String updateUser(@PathVariable Long id,
                             @Valid @ModelAttribute("user") User user,
                             BindingResult result,
                             @RequestParam("roleId") Long roleId,
                             Model model,
                             RedirectAttributes redirectAttributes) {
        // Ignore password validation on edit if left blank
        if (result.hasErrors() && !(result.getFieldErrorCount() == 1 && result.hasFieldErrors("password"))) {
            model.addAttribute("roles", userService.findAllRoles());
            model.addAttribute("isEdit", true);
            return "user-form";
        }

        try {
            userService.updateUser(id, user, roleId);
            redirectAttributes.addFlashAttribute("successMessage", "User updated successfully!");
            return "redirect:/users";
        } catch (IllegalArgumentException e) {
            model.addAttribute("errorMessage", e.getMessage());
            model.addAttribute("roles", userService.findAllRoles());
            model.addAttribute("isEdit", true);
            return "user-form";
        }
    }

    @PostMapping("/toggle/{id}")
    public String toggleUserActive(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            userService.toggleActive(id);
            redirectAttributes.addFlashAttribute("successMessage", "User status updated!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Failed to update user status.");
        }
        return "redirect:/users";
    }
}
