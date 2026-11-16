// import React from 'react';
import { useState, useEffect } from 'react';
import { TextField, Typography } from '@mui/material';
import axios from 'axios';
import CardDisplay from './CardDisplay';


function CardSearch() {
    const [searchTerm, setSearchTerm] = useState('');
    const [searchResults, setSearchResults] = useState<any[]>([]);
    const [selectedCard, setSelectedCard] = useState<any>(null);

    useEffect(() => {
        if( searchTerm.length > 2 ) {
            axios.get(`http://localhost:3001/api/cards/search?name=${searchTerm}`)
                .then(response => setSearchResults(response.data))
                .catch(error => console.error('Error fetching cards:', error));
        }
    }, [searchTerm]);

    const getImageUrl = (card: any) => {
        if( card.card_json.image_uris ) {
            return card.card_json.image_uris.small;
        }
        if( card.card_json.card_faces && card.card_json.card_faces[0]?.image_uris ) {
            return card.card_json.card_faces[0].image_uris.small;
        }
        return ''; // fallback
    };
    
    return (
        <div>
            <TextField 
                label="Search cards"
                value={searchTerm}
                onChange={(e) => setSearchTerm(e.target.value)}
            />
            {searchResults.map((card: any) => (
                <Typography 
                    key={card.scryfall_id}
                    onClick={() => setSelectedCard(card)}
                    style={{ cursor: 'pointer' }}
                >
                    {card.card_json.name} - {card.card_json.set_name}
                </Typography>
            ))}

            {selectedCard && (
                <CardDisplay 
                    name={selectedCard.card_json.name}
                    imageUrl={getImageUrl(selectedCard)}
                    type={selectedCard.card_json.type_line}
                />
            )}
        </div>
    );
}


export default CardSearch;
