package com.finance.dashboard.repository;

import com.finance.dashboard.model.FinancialRecord;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

public interface FinancialRecordRepository extends JpaRepository<FinancialRecord, Long> {

    List<FinancialRecord> findByType(String type);

    List<FinancialRecord> findByCategory(String category);

    List<FinancialRecord> findByRecordDateBetween(LocalDate start, LocalDate end);

    List<FinancialRecord> findByTypeAndRecordDateBetween(String type, LocalDate start, LocalDate end);

    List<FinancialRecord> findAllByOrderByRecordDateDesc();

    @Query("SELECT COALESCE(SUM(f.amount), 0) FROM FinancialRecord f WHERE f.type = :type")
    BigDecimal sumByType(@Param("type") String type);

    @Query("SELECT COALESCE(SUM(f.amount), 0) FROM FinancialRecord f WHERE f.type = :type AND f.recordDate BETWEEN :start AND :end")
    BigDecimal sumByTypeAndDateRange(@Param("type") String type, @Param("start") LocalDate start, @Param("end") LocalDate end);

    @Query("SELECT f.category, SUM(f.amount) FROM FinancialRecord f WHERE f.type = :type GROUP BY f.category ORDER BY SUM(f.amount) DESC")
    List<Object[]> sumByTypeGroupedByCategory(@Param("type") String type);

    @Query("SELECT FUNCTION('MONTH', f.recordDate), f.type, SUM(f.amount) FROM FinancialRecord f WHERE FUNCTION('YEAR', f.recordDate) = :year GROUP BY FUNCTION('MONTH', f.recordDate), f.type ORDER BY FUNCTION('MONTH', f.recordDate)")
    List<Object[]> monthlyTrendsByYear(@Param("year") int year);

    @Query("SELECT DISTINCT f.category FROM FinancialRecord f ORDER BY f.category")
    List<String> findDistinctCategories();

    long countByType(String type);
}
