import { useState, useEffect } from 'react';
import axios from 'axios';
import { SimpleTreeView } from '@mui/x-tree-view/SimpleTreeView';
import { TreeItem } from '@mui/x-tree-view/TreeItem';


function Collections() {
    const [collections, setCollections] = useState([]);

    const groupedCollections = collections.reduce( (acc: any, collection: any) => {
        if( !acc[collection.collection_type] ) {
            acc[collection.collection_type] = [];
        }
        acc[collection.collection_type].push(collection);
        return acc;
    }, {});

    useEffect(() => {
        axios.get(`http://localhost:3001/api/collections/`)
            .then(response => setCollections(response.data))
            .catch(error => console.error('Error fetching collection:', error));
    }, []);

    return (
        <div style={{ padding: '10px' }}>
            <SimpleTreeView>
                {Object.keys(groupedCollections).map((type) => (
                    <TreeItem itemId={type} label={type}>
                        {groupedCollections[type].map((collection: any) => (
                            <TreeItem 
                                itemId={collection.collection_id.toString()} 
                                label={collection.collection_name} 
                            />
                        ))}
                    </TreeItem>
                ))}
            </SimpleTreeView>
        </div>
    );
}

export default Collections;