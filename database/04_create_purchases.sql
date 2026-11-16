-- Purchases (invoice level)
CREATE TABLE brainstorm.purchases (
    purchase_id SERIAL PRIMARY KEY,
    purchase_date DATE NOT NULL,
    source VARCHAR(100), -- 'TCGPlayer', 'CardSphere', 'Local Store', 'Trade'
    source_reference VARCHAR(255), -- Invoice number, etc.
    subtotal DECIMAL(10, 2),
    shipping_cost DECIMAL(10, 2),
    sales_tax DECIMAL(10, 2),
    total_cost DECIMAL(10, 2),
    tracking_number VARCHAR(255),
    notes TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);
