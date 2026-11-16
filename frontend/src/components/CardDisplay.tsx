import React from 'react';
import { Card as MUICard, CardContent as MUICardContent, CardMedia as MUICardMedia, Typography } from '@mui/material';


interface CardDisplayProps {
    name: string;
    imageUrl: string;
    type: string;
}


function CardDisplay( { name, imageUrl, type }: CardDisplayProps ) {
    return (
        <MUICard sx={{ maxWidth: 300 }}>
            <MUICardMedia
                component="img"
                image={imageUrl}
                alt={name}
            />
            <MUICardContent>
                <Typography variant="h5">
                    {name}
                </Typography>
                <Typography variant="body2" color="text.secondary">
                    {type}
                </Typography>
            </MUICardContent>
        </MUICard>
    );
}

export default CardDisplay;
