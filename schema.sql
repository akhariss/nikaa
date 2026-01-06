
-- Users table
CREATE TABLE users (
  id VARCHAR(255) PRIMARY KEY DEFAULT gen_random_uuid(),
  clerk_id VARCHAR(255) NOT NULL UNIQUE,
  partner_1 VARCHAR(255),
  partner_2 VARCHAR(255),
  wedding_date TIMESTAMP,
  target_budget DECIMAL(15, 2),
  created_at TIMESTAMP DEFAULT NOW() NOT NULL
);

-- Budgets table
CREATE TABLE budgets (
  id VARCHAR(255) PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id VARCHAR(255) NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  category VARCHAR(100) NOT NULL,
  estimated DECIMAL(15, 2) NOT NULL,
  actual DECIMAL(15, 2) DEFAULT 0,
  priority VARCHAR(20) DEFAULT 'medium',
  notes TEXT,
  created_at TIMESTAMP DEFAULT NOW() NOT NULL
);

-- Savings table
CREATE TABLE savings (
  id VARCHAR(255) PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id VARCHAR(255) NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  date TIMESTAMP NOT NULL,
  amount DECIMAL(15, 2) NOT NULL,
  source VARCHAR(100),
  note TEXT,
  created_at TIMESTAMP DEFAULT NOW() NOT NULL
);

-- Vendors table
CREATE TABLE vendors (
  id VARCHAR(255) PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id VARCHAR(255) NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  name VARCHAR(255) NOT NULL,
  category VARCHAR(100) NOT NULL,
  phone VARCHAR(50),
  email VARCHAR(255),
  website VARCHAR(500),
  price_estimate DECIMAL(15, 2),
  is_selected BOOLEAN DEFAULT false,
  notes TEXT,
  created_at TIMESTAMP DEFAULT NOW() NOT NULL
);

-- Guests table
CREATE TABLE guests (
  id VARCHAR(255) PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id VARCHAR(255) NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  name VARCHAR(255) NOT NULL,
  group_name VARCHAR(100),
  pax INTEGER DEFAULT 1,
  rsvp_status VARCHAR(50) DEFAULT 'pending',
  note TEXT,
  created_at TIMESTAMP DEFAULT NOW() NOT NULL
);

-- Indexes for better performance
CREATE INDEX idx_budgets_user_id ON budgets(user_id);
CREATE INDEX idx_savings_user_id ON savings(user_id);
CREATE INDEX idx_vendors_user_id ON vendors(user_id);
CREATE INDEX idx_guests_user_id ON guests(user_id);
CREATE INDEX idx_users_clerk_id ON users(clerk_id);
