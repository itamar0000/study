from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI()

class TextPayload(BaseModel):
    text: str

@app.post("/chunk")
def chunk_text(payload: TextPayload):
    # A dummy chunker: just splits the text by spaces
    chunks = payload.text.split(" ")
    return {"original": payload.text, "chunks": chunks, "chunk_count": len(chunks)}