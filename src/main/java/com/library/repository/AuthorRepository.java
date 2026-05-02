package com.library.repository;

import com.library.entity.Author;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface AuthorRepository extends JpaRepository<Author, Long> {

    // Custom query - find authors by nationality
    List<Author> findByNationality(String nationality);

    // Custom JPQL query
    @Query("SELECT a FROM Author a WHERE a.birthYear > :year")
    List<Author> findAuthorsAfterYear(int year);
}
