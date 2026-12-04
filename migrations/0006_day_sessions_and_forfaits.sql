CREATE TABLE IF NOT EXISTS day_sessions (
 id TEXT PRIMARY KEY,
 business_id TEXT NOT NULL REFERENCES businesses(id),
 branch_id TEXT NOT NULL REFERENCES branches(id),
 employee_id TEXT NOT NULL REFERENCES users(id),
 business_date TEXT NOT NULL,
 started_at TEXT NOT NULL,
 opening_cash INTEGER NOT NULL DEFAULT 0,
 opening_personal_cash INTEGER NOT NULL DEFAULT 0,
 opening_electronic_counts TEXT NOT NULL DEFAULT '{}',
 status TEXT NOT NULL DEFAULT 'open' CHECK(status IN ('open','closed')),
 closed_at TEXT,
 UNIQUE(branch_id,employee_id,business_date)
);
CREATE INDEX IF NOT EXISTS day_sessions_business_date ON day_sessions(business_id,business_date);
CREATE TABLE IF NOT EXISTS service_sales (
 id TEXT PRIMARY KEY,
 business_id TEXT NOT NULL REFERENCES businesses(id),
 branch_id TEXT NOT NULL REFERENCES branches(id),
 employee_id TEXT NOT NULL REFERENCES users(id),
 account_id TEXT NOT NULL REFERENCES accounts(id),
 operator_name TEXT NOT NULL,
 package_type TEXT NOT NULL,
 phone TEXT,
 description TEXT,
 amount INTEGER NOT NULL CHECK(amount > 0),
 commission INTEGER NOT NULL DEFAULT 0,
 created_at TEXT NOT NULL,
 client_created_id TEXT UNIQUE
);
CREATE TABLE IF NOT EXISTS service_movements (
 id TEXT PRIMARY KEY,
 sale_id TEXT NOT NULL REFERENCES service_sales(id),
 account_id TEXT NOT NULL REFERENCES accounts(id),
 delta INTEGER NOT NULL,
 created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS service_movements_account ON service_movements(account_id,created_at);
CREATE INDEX IF NOT EXISTS service_sales_branch_date ON service_sales(branch_id,created_at);