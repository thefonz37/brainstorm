-- Sales invoices (header level)
CREATE TABLE brainstorm.sales_invoices (
    invoice_id SERIAL PRIMARY KEY,
    invoice_date DATE NOT NULL,
    invoice_number VARCHAR(255),
    destination VARCHAR(100), -- 'TCGPlayer', 'CardSphere', 'Buylist', 'Manual'
    destination_reference VARCHAR(255),
    buyer_name VARCHAR(255),
    subtotal DECIMAL(10, 2),
    shipping_cost DECIMAL(10, 2),
    sales_tax DECIMAL(10, 2),
    fees DECIMAL(10, 2),
    total_revenue DECIMAL(10, 2),
    tracking_number VARCHAR(255),
    notes TEXT,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);
