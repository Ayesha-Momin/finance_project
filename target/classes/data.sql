-- =============================================
-- Seed Data for Finance Dashboard
-- =============================================

-- Roles
INSERT INTO roles (name, description) VALUES ('ADMIN', 'Full system access - manage users, roles, and all records');
INSERT INTO roles (name, description) VALUES ('ANALYST', 'Can view dashboard, create and edit financial records');
INSERT INTO roles (name, description) VALUES ('VIEWER', 'Read-only access to dashboard and financial records');

-- Users (passwords are BCrypt encoded)
-- admin123
INSERT INTO users (username, password, full_name, email, active, role_id) VALUES ('admin', '$2b$10$p5KsBEN0F2VE/.HbPa/jNObvO8aIwIrzKdL9cYAWoJ4VkpjRrlXu.', 'System Administrator', 'admin@finance.com', true, 1);
-- analyst123
INSERT INTO users (username, password, full_name, email, active, role_id) VALUES ('analyst', '$2b$10$2DqiP1e/v4rR9NOE.BVIuOGXIEJmHwVDqHs8sW.g4RZzButOx4hF6', 'Shafi Analyst', 'analyst@finance.com', true, 2);
-- viewer123
INSERT INTO users (username, password, full_name, email, active, role_id) VALUES ('viewer', '$2b$10$MGBjrKU1Nm9VDIPHECaw0u5dMpeCHIjx37ZA4ekqo.j2FXJbRfK4i', 'Ayesha Viewer', 'viewer@finance.com', true, 3);

-- Financial Records - Income
INSERT INTO financial_records (title, description, amount, type, category, record_date, created_by) VALUES ('Q1 Product Revenue', 'Revenue from product sales in Q1', 125000.00, 'INCOME', 'Sales', '2026-01-15', 1);
INSERT INTO financial_records (title, description, amount, type, category, record_date, created_by) VALUES ('Consulting Services', 'Enterprise consulting engagement', 45000.00, 'INCOME', 'Services', '2026-01-22', 2);
INSERT INTO financial_records (title, description, amount, type, category, record_date, created_by) VALUES ('Investment Returns', 'Quarterly investment portfolio returns', 18500.00, 'INCOME', 'Investments', '2026-02-01', 1);
INSERT INTO financial_records (title, description, amount, type, category, record_date, created_by) VALUES ('License Fees', 'Annual software license renewals', 67000.00, 'INCOME', 'Licensing', '2026-02-10', 2);
INSERT INTO financial_records (title, description, amount, type, category, record_date, created_by) VALUES ('Q2 Product Revenue', 'Revenue from product sales in Q2', 138000.00, 'INCOME', 'Sales', '2026-03-05', 1);
INSERT INTO financial_records (title, description, amount, type, category, record_date, created_by) VALUES ('Partner Commissions', 'Referral partner commission income', 12300.00, 'INCOME', 'Commissions', '2026-03-18', 2);

-- Financial Records - Expenses
INSERT INTO financial_records (title, description, amount, type, category, record_date, created_by) VALUES ('Office Lease Payment', 'Monthly headquarters lease', 15000.00, 'EXPENSE', 'Rent', '2026-01-01', 1);
INSERT INTO financial_records (title, description, amount, type, category, record_date, created_by) VALUES ('Employee Payroll', 'January payroll processing', 85000.00, 'EXPENSE', 'Payroll', '2026-01-30', 1);
INSERT INTO financial_records (title, description, amount, type, category, record_date, created_by) VALUES ('Cloud Infrastructure', 'AWS and Azure hosting costs', 12500.00, 'EXPENSE', 'Technology', '2026-02-05', 2);
INSERT INTO financial_records (title, description, amount, type, category, record_date, created_by) VALUES ('Marketing Campaign', 'Q1 digital marketing spend', 28000.00, 'EXPENSE', 'Marketing', '2026-02-15', 1);
INSERT INTO financial_records (title, description, amount, type, category, record_date, created_by) VALUES ('Employee Payroll', 'February payroll processing', 87000.00, 'EXPENSE', 'Payroll', '2026-02-28', 1);
INSERT INTO financial_records (title, description, amount, type, category, record_date, created_by) VALUES ('Software Subscriptions', 'SaaS tools and development licenses', 4500.00, 'EXPENSE', 'Technology', '2026-03-01', 2);
INSERT INTO financial_records (title, description, amount, type, category, record_date, created_by) VALUES ('Travel Expenses', 'Team travel for client meetings', 8200.00, 'EXPENSE', 'Travel', '2026-03-10', 2);
INSERT INTO financial_records (title, description, amount, type, category, record_date, created_by) VALUES ('Office Supplies', 'Quarterly office supply order', 2800.00, 'EXPENSE', 'Operations', '2026-03-20', 1);
INSERT INTO financial_records (title, description, amount, type, category, record_date, created_by) VALUES ('Employee Payroll', 'March payroll processing', 89000.00, 'EXPENSE', 'Payroll', '2026-03-31', 1);
