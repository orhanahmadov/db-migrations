ALTER TABLE customers ADD COLUMN loyalty_tier VARCHAR(20) DEFAULT 'bronze' NOT NULL;

CREATE TABLE loyalty_transactions (
    transaction_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL CONSTRAINT fk_loyalty_customer REFERENCES customers(customer_id) ON DELETE CASCADE,
    points_earned INT DEFAULT 0 NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW() NOT NULL
);

CREATE INDEX idx_loyalty_customer ON loyalty_transactions(customer_id);