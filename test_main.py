from fastapi.testclient import TestClient
from main import app

client = TestClient(app)

def test_chunk_text():
    # We send a fake request to our API
    response = client.post("/chunk", json={"text": "Ship it to production"})
    
    # We check if the API responded successfully (HTTP 200)
    assert response.status_code == 200
    
    # We check if our logic actually worked
    data = response.json()
    assert data["chunk_count"] == 4
    assert data["chunks"] == ["Ship", "it", "to", "production"]