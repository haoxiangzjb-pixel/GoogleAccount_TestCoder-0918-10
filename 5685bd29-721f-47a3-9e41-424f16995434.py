from fastapi import FastAPI

app = FastAPI()


@app.post("/endpoint")
async def post_endpoint(request: dict):
    """
    A POST endpoint that accepts JSON data.
    
    Args:
        request: The JSON payload sent in the POST request
        
    Returns:
        A confirmation message with the received data
    """
    return {
        "message": "Data received successfully",
        "received_data": request
    }


if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
