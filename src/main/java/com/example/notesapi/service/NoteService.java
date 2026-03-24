package com.example.notesapi.service;

import com.example.notesapi.entity.Note;
import com.example.notesapi.exception.ResourceNotFoundException;
import com.example.notesapi.repository.NoteRepository;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.List;

@Service
public class NoteService {

    private final NoteRepository noteRepository;

    public NoteService(NoteRepository noteRepository) {
        this.noteRepository = noteRepository;
    }

    public Note createNote(Note note) {
        return noteRepository.save(note);
    }

    public List<Note> getAllNotes() {
        return noteRepository.findAll();
    }

    public List<Note> searchByTitle(String title) {
        if (!StringUtils.hasText(title)) {
            return noteRepository.findAll();
        }
        return noteRepository.findByTitleContainingIgnoreCaseOrderByUpdatedAtDesc(title.trim());
    }

    public Note getNoteById(Long id) {
        return noteRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Note not found with id: " + id));
    }

    public Note updateNote(Long id, Note payload) {
        Note existingNote = getNoteById(id);
        existingNote.setTitle(payload.getTitle());
        existingNote.setContent(payload.getContent());
        return noteRepository.save(existingNote);
    }

    public void deleteNote(Long id) {
        Note existingNote = getNoteById(id);
        noteRepository.delete(existingNote);
    }
}
