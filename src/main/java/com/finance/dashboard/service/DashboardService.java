package com.finance.dashboard.service;

import com.finance.dashboard.dto.CategoryTotal;
import com.finance.dashboard.dto.DashboardSummary;
import com.finance.dashboard.dto.MonthlyTrend;
import com.finance.dashboard.repository.FinancialRecordRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.Month;
import java.time.format.TextStyle;
import java.util.*;
import java.util.stream.Collectors;

@Service
@Transactional(readOnly = true)
public class DashboardService {

    private final FinancialRecordRepository recordRepository;

    public DashboardService(FinancialRecordRepository recordRepository) {
        this.recordRepository = recordRepository;
    }

    public DashboardSummary getSummary() {
        DashboardSummary summary = new DashboardSummary();

        BigDecimal totalIncome = recordRepository.sumByType("INCOME");
        BigDecimal totalExpenses = recordRepository.sumByType("EXPENSE");

        summary.setTotalIncome(totalIncome);
        summary.setTotalExpenses(totalExpenses);
        summary.setNetBalance(totalIncome.subtract(totalExpenses));
        summary.setTotalRecords(recordRepository.count());
        summary.setIncomeCount(recordRepository.countByType("INCOME"));
        summary.setExpenseCount(recordRepository.countByType("EXPENSE"));

        // Category breakdowns
        summary.setIncomeByCategory(buildCategoryTotals(
                recordRepository.sumByTypeGroupedByCategory("INCOME")));
        summary.setExpenseByCategory(buildCategoryTotals(
                recordRepository.sumByTypeGroupedByCategory("EXPENSE")));

        // Monthly trends for current year
        int currentYear = LocalDate.now().getYear();
        summary.setMonthlyTrends(buildMonthlyTrends(
                recordRepository.monthlyTrendsByYear(currentYear)));

        return summary;
    }

    private List<CategoryTotal> buildCategoryTotals(List<Object[]> rows) {
        return rows.stream()
                .map(row -> new CategoryTotal((String) row[0], (BigDecimal) row[1]))
                .collect(Collectors.toList());
    }

    private List<MonthlyTrend> buildMonthlyTrends(List<Object[]> rows) {
        Map<Integer, MonthlyTrend> trendMap = new TreeMap<>();

        // Initialize all 12 months
        for (int m = 1; m <= 12; m++) {
            String monthName = Month.of(m).getDisplayName(TextStyle.SHORT, Locale.ENGLISH);
            trendMap.put(m, new MonthlyTrend(m, monthName, BigDecimal.ZERO, BigDecimal.ZERO));
        }

        // Fill in actual data
        for (Object[] row : rows) {
            int month = ((Number) row[0]).intValue();
            String type = (String) row[1];
            BigDecimal amount = (BigDecimal) row[2];

            MonthlyTrend trend = trendMap.get(month);
            if ("INCOME".equals(type)) {
                trend.setIncome(amount);
            } else {
                trend.setExpense(amount);
            }
        }

        return new ArrayList<>(trendMap.values());
    }
}
