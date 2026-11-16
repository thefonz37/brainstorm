-- Collections table (collections, decks, wishlists, etc.)
CREATE TABLE brainstorm.collections (
    collection_id SERIAL PRIMARY KEY,
    collection_name VARCHAR(255) NOT NULL,
    collection_type VARCHAR(50) NOT NULL, -- 'collection', 'deck', 'wishlist', etc.
    description TEXT,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);
