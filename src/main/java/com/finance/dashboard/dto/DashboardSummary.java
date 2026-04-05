package com.finance.dashboard.dto;

import java.math.BigDecimal;
import java.util.List;

public class DashboardSummary {

    private BigDecimal totalIncome;
    private BigDecimal totalExpenses;
    private BigDecimal netBalance;
    private long totalRecords;
    private long incomeCount;
    private long expenseCount;
    private List<CategoryTotal> incomeByCategory;
    private List<CategoryTotal> expenseByCategory;
    private List<MonthlyTrend> monthlyTrends;

    public DashboardSummary() {}

    // Getters and Setters
    public BigDecimal getTotalIncome() { return totalIncome; }
    public void setTotalIncome(BigDecimal totalIncome) { this.totalIncome = totalIncome; }

    public BigDecimal getTotalExpenses() { return totalExpenses; }
    public void setTotalExpenses(BigDecimal totalExpenses) { this.totalExpenses = totalExpenses; }

    public BigDecimal getNetBalance() { return netBalance; }
    public void setNetBalance(BigDecimal netBalance) { this.netBalance = netBalance; }

    public long getTotalRecords() { return totalRecords; }
    public void setTotalRecords(long totalRecords) { this.totalRecords = totalRecords; }

    public long getIncomeCount() { return incomeCount; }
    public void setIncomeCount(long incomeCount) { this.incomeCount = incomeCount; }

    public long getExpenseCount() { return expenseCount; }
    public void setExpenseCount(long expenseCount) { this.expenseCount = expenseCount; }

    public List<CategoryTotal> getIncomeByCategory() { return incomeByCategory; }
    public void setIncomeByCategory(List<CategoryTotal> incomeByCategory) { this.incomeByCategory = incomeByCategory; }

    public List<CategoryTotal> getExpenseByCategory() { return expenseByCategory; }
    public void setExpenseByCategory(List<CategoryTotal> expenseByCategory) { this.expenseByCategory = expenseByCategory; }

    public List<MonthlyTrend> getMonthlyTrends() { return monthlyTrends; }
    public void setMonthlyTrends(List<MonthlyTrend> monthlyTrends) { this.monthlyTrends = monthlyTrends; }
}
