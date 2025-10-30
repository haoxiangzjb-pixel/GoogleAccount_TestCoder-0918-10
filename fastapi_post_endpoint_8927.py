from fastapi import FastAPI
from pydantic import BaseModel
from typing import Optional
import random
import string

app = FastAPI()

# Define a request model
class ItemRequest(BaseModel):
    name: str
    description: Optional[str] = None
    value: int

# Define a response model
class ItemResponse(BaseModel):
    id: str
    name: str
    description: Optional[str] = None
    value: int
    message: str

@app.post("/items/", response_model=ItemResponse)
async def create_item(item: ItemRequest):
    """
    POST endpoint that accepts JSON data and returns a response with a randomly generated ID
    """
    # Generate a random ID
    random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    
    # Create response object
    response = ItemResponse(
        id=random_id,
        name=item.name,
        description=item.description,
        value=item.value,
        message="Item created successfully"
    )
    
    return response

# Health check endpoint
@app.get("/")
async def root():
    return {"message": "FastAPI POST endpoint is running!"}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)