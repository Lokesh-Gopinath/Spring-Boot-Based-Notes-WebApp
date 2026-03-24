package com.example.notesapi.web;

import com.example.notesapi.entity.AppUser;
import com.example.notesapi.entity.Note;
import com.example.notesapi.service.AuthService;
import com.example.notesapi.service.NoteService;
import com.example.notesapi.web.dto.LoginForm;
import com.example.notesapi.web.dto.SignupForm;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.SessionAttributes;

@Controller
@RequestMapping("/app")
@SessionAttributes("authUsername")
public class NoteWebController {

    private static final String SESSION_USER_ID = "authUserId";
    private static final String SESSION_USERNAME = "authUsername";

    private final NoteService noteService;
    private final AuthService authService;

    public NoteWebController(NoteService noteService, AuthService authService) {
        this.noteService = noteService;
        this.authService = authService;
    }

    @GetMapping({"", "/"})
    public String index(HttpSession session) {
        return isAuthenticated(session) ? "redirect:/app/notes" : "home";
    }

    @GetMapping("/auth")
    public String authPage(Model model, HttpSession session) {
        if (isAuthenticated(session)) {
            return "redirect:/app/notes";
        }
        ensureAuthDefaults(model);
        return "auth";
    }

    @GetMapping("/signup")
    public String signupPage() {
        return "redirect:/app/auth#signup";
    }

    @PostMapping("/signup")
    public String signup(@ModelAttribute SignupForm signupForm, Model model, HttpSession session) {
        try {
            AppUser user = authService.register(signupForm.getEmail(), signupForm.getUsername(), signupForm.getPassword());
            session.setAttribute(SESSION_USER_ID, user.getId());
            session.setAttribute(SESSION_USERNAME, user.getUsername());
            return "redirect:/app/notes";
        } catch (IllegalArgumentException ex) {
            ensureAuthDefaults(model);
            model.addAttribute("signupError", ex.getMessage());
            model.addAttribute("signupEmail", signupForm.getEmail());
            model.addAttribute("signupUsername", signupForm.getUsername());
            return "auth";
        }
    }

    @GetMapping("/login")
    public String loginPage() {
        return "redirect:/app/auth#signin";
    }

    @PostMapping("/login")
    public String login(@ModelAttribute LoginForm loginForm, Model model, HttpSession session) {
        return authService.login(loginForm.getEmailOrUsername(), loginForm.getPassword())
                .map(user -> {
                    session.setAttribute(SESSION_USER_ID, user.getId());
                    session.setAttribute(SESSION_USERNAME, user.getUsername());
                    return "redirect:/app/notes";
                })
                .orElseGet(() -> {
                    ensureAuthDefaults(model);
                    model.addAttribute("loginError", "Invalid username/email or password");
                    model.addAttribute("loginIdentity", loginForm.getEmailOrUsername());
                    return "auth";
                });
    }

    @PostMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/app/auth";
    }

    @GetMapping("/notes")
    public String listNotes(@RequestParam(required = false) String title, Model model, HttpSession session) {
        if (!isAuthenticated(session)) {
            return "redirect:/app/auth";
        }
        model.addAttribute("notes", noteService.searchByTitle(title));
        model.addAttribute("searchTitle", title == null ? "" : title);
        model.addAttribute("newNote", new Note());
        model.addAttribute("authUsername", session.getAttribute(SESSION_USERNAME));
        return "notes";
    }

    @PostMapping("/notes/save")
    public String saveNote(@ModelAttribute("newNote") Note note, HttpSession session) {
        if (!isAuthenticated(session)) {
            return "redirect:/app/auth";
        }
        noteService.createNote(note);
        return "redirect:/app/notes";
    }

    @GetMapping("/notes/{id}")
    public String viewNote(@PathVariable Long id, Model model, HttpSession session) {
        if (!isAuthenticated(session)) {
            return "redirect:/app/auth";
        }
        model.addAttribute("note", noteService.getNoteById(id));
        model.addAttribute("authUsername", session.getAttribute(SESSION_USERNAME));
        return "view";
    }

    @GetMapping("/notes/{id}/edit")
    public String editNote(@PathVariable Long id, Model model, HttpSession session) {
        if (!isAuthenticated(session)) {
            return "redirect:/app/auth";
        }
        model.addAttribute("note", noteService.getNoteById(id));
        model.addAttribute("authUsername", session.getAttribute(SESSION_USERNAME));
        return "form";
    }

    @PostMapping("/notes/{id}/update")
    public String updateNote(@PathVariable Long id, @ModelAttribute Note note, HttpSession session) {
        if (!isAuthenticated(session)) {
            return "redirect:/app/auth";
        }
        noteService.updateNote(id, note);
        return "redirect:/app/notes";
    }

    @GetMapping("/notes/{id}/delete")
    public String deleteNote(@PathVariable Long id, HttpSession session) {
        if (!isAuthenticated(session)) {
            return "redirect:/app/auth";
        }
        noteService.deleteNote(id);
        return "redirect:/app/notes";
    }

    private void ensureAuthDefaults(Model model) {
        if (!model.containsAttribute("signupEmail")) {
            model.addAttribute("signupEmail", "");
        }
        if (!model.containsAttribute("signupUsername")) {
            model.addAttribute("signupUsername", "");
        }
        if (!model.containsAttribute("loginIdentity")) {
            model.addAttribute("loginIdentity", "");
        }
    }

    private boolean isAuthenticated(HttpSession session) {
        return session.getAttribute(SESSION_USER_ID) != null;
    }
}
