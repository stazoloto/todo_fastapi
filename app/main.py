from fastapi import FastAPI

from app.routers import todos
from app.database import engine
from app import models

models.Base.metadata.create_all(bind=engine)

app = FastAPI(
    title="Todo API",
    version="1.0.0"
)

app.include_router(todos.router)

@app.get("/")
def read_root():
    return {"message": "Welcome to Todo API"}