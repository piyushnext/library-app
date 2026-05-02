package com.library.controller;

import com.library.entity.Author;
import com.library.service.AuthorService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/authors")
public class AuthorController {

    @Autowired
    private AuthorService authorService;

    // READ - List all authors
    @GetMapping("/list")
    public String listAuthors(Model model) {
        model.addAttribute("authors", authorService.getAllAuthors());
        return "author-list";
    }

    // CREATE - Show form
    @GetMapping("/add")
    public String showAddForm(Model model) {
        model.addAttribute("author", new Author());
        model.addAttribute("pageTitle", "Add New Author");
        return "author-form";
    }

    // CREATE - Submit form
    @PostMapping("/add")
    public String addAuthor(@Valid @ModelAttribute("author") Author author,
                            BindingResult result,
                            RedirectAttributes ra,
                            Model model) {
        if (result.hasErrors()) {
            model.addAttribute("pageTitle", "Add New Author");
            return "author-form";
        }
        try {
            authorService.saveAuthor(author);
            ra.addFlashAttribute("successMsg", "Author added successfully!");
        } catch (DataIntegrityViolationException e) {
            ra.addFlashAttribute("errorMsg", "Data integrity error: " + e.getMessage());
        }
        return "redirect:/authors/list";
    }

    // UPDATE - Show edit form
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Long id, Model model) {
        model.addAttribute("author", authorService.getAuthorById(id));
        model.addAttribute("pageTitle", "Edit Author");
        return "author-form";
    }

    // UPDATE - Submit edit form
    @PostMapping("/edit/{id}")
    public String updateAuthor(@PathVariable Long id,
                               @Valid @ModelAttribute("author") Author author,
                               BindingResult result,
                               RedirectAttributes ra,
                               Model model) {
        if (result.hasErrors()) {
            model.addAttribute("pageTitle", "Edit Author");
            return "author-form";
        }
        try {
            authorService.updateAuthor(id, author);
            ra.addFlashAttribute("successMsg", "Author updated successfully!");
        } catch (DataIntegrityViolationException e) {
            ra.addFlashAttribute("errorMsg", "Update failed: " + e.getMessage());
        }
        return "redirect:/authors/list";
    }

    // DELETE
    @GetMapping("/delete/{id}")
    public String deleteAuthor(@PathVariable Long id, RedirectAttributes ra) {
        try {
            authorService.deleteAuthor(id);
            ra.addFlashAttribute("successMsg", "Author deleted successfully!");
        } catch (Exception e) {
            ra.addFlashAttribute("errorMsg", "Cannot delete: Author has associated books.");
        }
        return "redirect:/authors/list";
    }
}
