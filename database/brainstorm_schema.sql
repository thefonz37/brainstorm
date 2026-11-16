-- Brainstorm MTG Collection Manager Database Schema
-- Run this in pgAdmin against your postgres database

-- Create the brainstorm schema
CREATE SCHEMA IF NOT EXISTS brainstorm;

-- Collections table (collections, decks, wishlists, etc.)
CREATE TABLE brainstorm.collections (
    collection_id SERIAL PRIMARY KEY,
    collection_name VARCHAR(255) NOT NULL,
    collection_type VARCHAR(50) NOT NULL, -- 'collection', 'deck', 'wishlist', etc.
    description TEXT,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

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
