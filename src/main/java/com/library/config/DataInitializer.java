package com.library.config;

import com.library.entity.Author;
import com.library.entity.Book;
import com.library.repository.AuthorRepository;
import com.library.repository.BookRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.util.List;

@Component
public class DataInitializer implements CommandLineRunner {

    @Autowired
    private AuthorRepository authorRepository;

    @Autowired
    private BookRepository bookRepository;

    @Override
    public void run(String... args) throws Exception {
        if (authorRepository.count() == 0) {
            // Create 10 Authors
            Author a1 = new Author(null, "J.R.R. Tolkien", "British", 1892, null);
            Author a2 = new Author(null, "J.K. Rowling", "British", 1965, null);
            Author a3 = new Author(null, "George Orwell", "British", 1903, null);
            Author a4 = new Author(null, "Ernest Hemingway", "American", 1899, null);
            Author a5 = new Author(null, "Gabriel Garcia Marquez", "Colombian", 1927, null);
            Author a6 = new Author(null, "Leo Tolstoy", "Russian", 1828, null);
            Author a7 = new Author(null, "Fyodor Dostoevsky", "Russian", 1821, null);
            Author a8 = new Author(null, "Mark Twain", "American", 1835, null);
            Author a9 = new Author(null, "Jane Austen", "British", 1775, null);
            Author a10 = new Author(null, "Rabindranath Tagore", "Indian", 1861, null);

            List<Author> authors = authorRepository.saveAll(
                List.of(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
            );

            // Create 10 Books
            bookRepository.saveAll(List.of(
                new Book(null, "The Lord of the Rings", "Fantasy", 499.0, 1954, authors.get(0)),
                new Book(null, "Harry Potter and the Sorcerer's Stone", "Fantasy", 399.0, 1997, authors.get(1)),
                new Book(null, "1984", "Dystopian", 299.0, 1949, authors.get(2)),
                new Book(null, "Animal Farm", "Political Satire", 199.0, 1945, authors.get(2)),
                new Book(null, "The Old Man and the Sea", "Fiction", 249.0, 1952, authors.get(3)),
                new Book(null, "One Hundred Years of Solitude", "Magical Realism", 349.0, 1967, authors.get(4)),
                new Book(null, "War and Peace", "Historical Fiction", 599.0, 1869, authors.get(5)),
                new Book(null, "Crime and Punishment", "Psychological Fiction", 349.0, 1866, authors.get(6)),
                new Book(null, "The Adventures of Tom Sawyer", "Adventure", 229.0, 1876, authors.get(7)),
                new Book(null, "Pride and Prejudice", "Romance", 279.0, 1813, authors.get(8))
            ));

            System.out.println("✅ Sample data loaded: 10 authors and 10 books.");
        }
    }
}
