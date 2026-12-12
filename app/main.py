from fastapi import FastAPI

app = FastAPI()

@app.get("/")
def read_root():
    return {"message": "Hello from my first containerized FastAPI app!"}

@app.get("/health")
def health_check():
    return {"status": "ok"}
