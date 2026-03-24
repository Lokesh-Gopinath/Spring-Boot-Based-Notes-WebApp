package com.example.notesapi;

import com.example.notesapi.entity.Note;
import com.example.notesapi.repository.NoteRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;
import org.springframework.context.annotation.Bean;

@SpringBootApplication
public class NotesApiApplication extends SpringBootServletInitializer {

    public static void main(String[] args) {
        SpringApplication.run(NotesApiApplication.class, args);
    }

    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder application) {
        return application.sources(NotesApiApplication.class);
    }

    @Bean
    CommandLineRunner seedData(NoteRepository noteRepository) {
        return args -> {
            if (noteRepository.count() == 0) {
                noteRepository.save(new Note("Welcome", "This is your first note."));
                noteRepository.save(new Note("Docker Ready", "App is configured for PostgreSQL with Docker Compose."));
            }
        };
    }
}
