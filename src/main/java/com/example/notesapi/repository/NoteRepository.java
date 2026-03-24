package com.example.notesapi.repository;

import com.example.notesapi.entity.Note;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface NoteRepository extends JpaRepository<Note, Long> {

	List<Note> findByTitleContainingIgnoreCaseOrderByUpdatedAtDesc(String title);
}
