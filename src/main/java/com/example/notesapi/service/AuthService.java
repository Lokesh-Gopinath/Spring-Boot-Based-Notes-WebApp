package com.example.notesapi.service;

import com.example.notesapi.entity.AppUser;
import com.example.notesapi.repository.AppUserRepository;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.Optional;

@Service
public class AuthService {

    private final AppUserRepository appUserRepository;
    private final PasswordEncoder passwordEncoder;

    public AuthService(AppUserRepository appUserRepository, PasswordEncoder passwordEncoder) {
        this.appUserRepository = appUserRepository;
        this.passwordEncoder = passwordEncoder;
    }

    public AppUser register(String email, String username, String password) {
        validateRegistration(email, username, password);

        if (appUserRepository.existsByEmail(email)) {
            throw new IllegalArgumentException("Email already registered");
        }
        if (appUserRepository.existsByUsername(username)) {
            throw new IllegalArgumentException("Username already taken");
        }

        AppUser user = new AppUser();
        user.setEmail(email.trim().toLowerCase());
        user.setUsername(username.trim());
        user.setPasswordHash(passwordEncoder.encode(password));
        return appUserRepository.save(user);
    }

    public Optional<AppUser> login(String emailOrUsername, String password) {
        if (!StringUtils.hasText(emailOrUsername) || !StringUtils.hasText(password)) {
            return Optional.empty();
        }

        String login = emailOrUsername.trim();
        Optional<AppUser> userOptional = login.contains("@")
                ? appUserRepository.findByEmail(login.toLowerCase())
                : appUserRepository.findByUsername(login);

        return userOptional.filter(user -> passwordEncoder.matches(password, user.getPasswordHash()));
    }

    private void validateRegistration(String email, String username, String password) {
        String normalizedEmail = email == null ? "" : email.trim().toLowerCase();
        if (!StringUtils.hasText(normalizedEmail) || !normalizedEmail.endsWith("@gmail.com")) {
            throw new IllegalArgumentException("A valid Gmail address is required");
        }
        if (!StringUtils.hasText(username) || username.trim().length() < 3) {
            throw new IllegalArgumentException("Username must be at least 3 characters");
        }
        if (!StringUtils.hasText(password) || password.length() < 6) {
            throw new IllegalArgumentException("Password must be at least 6 characters");
        }
    }
}
