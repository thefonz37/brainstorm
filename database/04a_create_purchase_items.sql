-- Purchase items (line items with qty tracking)
CREATE TABLE brainstorm.purchase_items (
    item_id SERIAL PRIMARY KEY,
    purchase_id INTEGER NOT NULL REFERENCES brainstorm.purchases(purchase_id),
    scryfall_id VARCHAR(100) NOT NULL,
    card_name VARCHAR(255),
    set_name VARCHAR(100),
    condition VARCHAR(50),
    price DECIMAL(10, 2),
    original_qty INTEGER NOT NULL,
    received_qty INTEGER NOT NULL DEFAULT 0,
    cancelled BOOLEAN DEFAULT FALSE,
    receipt_date DATE,
    notes TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);
