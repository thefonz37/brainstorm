-- Sales invoice items (line items with qty tracking)
CREATE TABLE brainstorm.sales_invoice_items (
    item_id SERIAL PRIMARY KEY,
    invoice_id INTEGER NOT NULL REFERENCES brainstorm.sales_invoices(invoice_id),
    scryfall_id VARCHAR(100) NOT NULL,
    card_name VARCHAR(255),
    set_name VARCHAR(100),
    condition VARCHAR(50),
    price DECIMAL(10, 2),
    sold_qty INTEGER NOT NULL,
    refunded_qty INTEGER DEFAULT 0,
    notes TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);
