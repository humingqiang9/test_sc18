from fastapi import FastAPI
from pydantic import BaseModel
import uuid

app = FastAPI()

class Item(BaseModel):
    name: str
    description: str = None

@app.post("/items/")
async def create_item(item: Item):
    """
    POST endpoint that accepts item data and returns a confirmation
    """
    item_id = str(uuid.uuid4())
    return {
        "id": item_id,
        "name": item.name,
        "description": item.description,
        "message": "Item created successfully"
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)