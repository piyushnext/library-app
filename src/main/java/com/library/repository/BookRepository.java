package com.library.repository;

import com.library.entity.Book;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface BookRepository extends JpaRepository<Book, Long> {

    // Custom JPQL INNER JOIN query
    @Query("SELECT b FROM Book b INNER JOIN b.author a WHERE a.id = :authorId")
    List<Book> findBooksByAuthorId(@Param("authorId") Long authorId);

    // Native SQL INNER JOIN - returns all books with author info
    @Query(value = "SELECT b.id, b.title, b.genre, b.price, b.publication_year, " +
                   "a.name AS author_name, a.nationality " +
                   "FROM books b INNER JOIN authors a ON b.author_id = a.id",
           nativeQuery = true)
    List<Object[]> findAllBooksWithAuthorDetails();

    // Find books by genre
    List<Book> findByGenre(String genre);

    // Find books cheaper than a given price
    @Query("SELECT b FROM Book b INNER JOIN b.author a WHERE b.price < :maxPrice ORDER BY b.price ASC")
    List<Book> findAffordableBooks(@Param("maxPrice") double maxPrice);
}
