import React from 'react';
import CardDisplay from './components/CardDisplay';
import CardSearch from './components/CardSearch';
import Collections from './components/Collections';

function App() {
  // Sample card data (we'll replace this with real data later)
  const sampleCard = {
    name: 'Lightning Bolt',
    imageUrl: 'https://cards.scryfall.io/border_crop/front/b/5/b5d3dcab-2260-479d-9ef6-dfb92d4f6061.jpg?1783948623',
    type: 'Instant'
  };

  return (
    <div style={{ padding: '20px' }}>
      <h1>MTG Collection Manager</h1>
      <Collections />
      <CardSearch />
      <CardDisplay 
        name={sampleCard.name}
        imageUrl={sampleCard.imageUrl}
        type={sampleCard.type}
      />
    </div>
  );
}

export default App;
