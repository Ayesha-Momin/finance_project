package com.finance.dashboard.dto;

import java.math.BigDecimal;

public class MonthlyTrend {

    private int month;
    private String monthName;
    private BigDecimal income;
    private BigDecimal expense;

    public MonthlyTrend() {}

    public MonthlyTrend(int month, String monthName, BigDecimal income, BigDecimal expense) {
        this.month = month;
        this.monthName = monthName;
        this.income = income;
        this.expense = expense;
    }

    public int getMonth() { return month; }
    public void setMonth(int month) { this.month = month; }

    public String getMonthName() { return monthName; }
    public void setMonthName(String monthName) { this.monthName = monthName; }

    public BigDecimal getIncome() { return income; }
    public void setIncome(BigDecimal income) { this.income = income; }

    public BigDecimal getExpense() { return expense; }
    public void setExpense(BigDecimal expense) { this.expense = expense; }
}
