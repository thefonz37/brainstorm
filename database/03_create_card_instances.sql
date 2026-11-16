-- Card instances (one row per physical card)
CREATE TABLE brainstorm.card_instances (
    instance_id SERIAL PRIMARY KEY,
    scryfall_id VARCHAR(100) NOT NULL,
    collection_id INTEGER NOT NULL REFERENCES brainstorm.collections(collection_id),
    condition VARCHAR(50), -- 'NM', 'LP', 'MP', 'HP', 'D'
    foil BOOLEAN DEFAULT FALSE,
    purchase_item_id INTEGER REFERENCES brainstorm.purchase_items(item_id),
    sale_item_id INTEGER REFERENCES brainstorm.sales_invoice_items(item_id),
    notes TEXT,
    acquired_date DATE,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);
