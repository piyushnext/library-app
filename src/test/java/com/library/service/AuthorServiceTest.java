package com.library.service;

import com.library.entity.Author;
import com.library.repository.AuthorRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import java.util.List;
import java.util.Optional;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class AuthorServiceTest {

    @Mock private AuthorRepository authorRepository;
    @InjectMocks private AuthorService authorService;

    private Author testAuthor;

    @BeforeEach
    void setUp() {
        testAuthor = new Author(1L, "J.K. Rowling", "British", 1965, null);
    }

    @Test
    void testGetAllAuthors() {
        when(authorRepository.findAll()).thenReturn(List.of(testAuthor));
        List<Author> authors = authorService.getAllAuthors();
        assertEquals(1, authors.size());
        verify(authorRepository, times(1)).findAll();
    }

    @Test
    void testGetAuthorById_Found() {
        when(authorRepository.findById(1L)).thenReturn(Optional.of(testAuthor));
        Author found = authorService.getAuthorById(1L);
        assertNotNull(found);
        assertEquals("J.K. Rowling", found.getName());
    }

    @Test
    void testGetAuthorById_NotFound() {
        when(authorRepository.findById(99L)).thenReturn(Optional.empty());
        assertThrows(RuntimeException.class, () -> authorService.getAuthorById(99L));
    }

    @Test
    void testSaveAuthor() {
        when(authorRepository.save(testAuthor)).thenReturn(testAuthor);
        Author saved = authorService.saveAuthor(testAuthor);
        assertNotNull(saved);
        assertEquals("J.K. Rowling", saved.getName());
    }

    @Test
    void testUpdateAuthor() {
        Author updated = new Author(null, "Updated Name", "American", 1970, null);
        when(authorRepository.findById(1L)).thenReturn(Optional.of(testAuthor));
        when(authorRepository.save(any(Author.class))).thenReturn(testAuthor);
        Author result = authorService.updateAuthor(1L, updated);
        assertNotNull(result);
        verify(authorRepository).save(any(Author.class));
    }

    @Test
    void testDeleteAuthor() {
        doNothing().when(authorRepository).deleteById(1L);
        authorService.deleteAuthor(1L);
        verify(authorRepository, times(1)).deleteById(1L);
    }
}
