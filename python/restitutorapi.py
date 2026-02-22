from fastapi import APIRouter, FastAPI

from pydantic import BaseModel
import pandas as pd
import joblib

router = APIRouter()
app = FastAPI()


class TotalInput(BaseModel):
    preg: float  # 임신횟수
    bls: float  # 혈당
    blp: float  # 혈압
    skin: float  # 피부두께
    insulin: float  # 인슐린
    bmi: float  # BMI
    fam: float  # 가족력지표
    age: float  # 나이


class InsertResponse(BaseModel):
    ok: bool
    result: int


knn = joblib.load("./diabetes_notna.h5")


@router.post("/insert")
def insert_and_predict(payload: TotalInput):
    t_data = [
        payload.preg,
        payload.bls,
        payload.blp,
        payload.skin,
        payload.insulin,
        payload.bmi,
        payload.fam,
        payload.age,
    ]

    return InsertResponse(
        ok=True,
        result=knn.predict([t_data])[0],
    )


app.include_router(router)

if __name__ == "__main__":
    import uvicorn

    uvicorn.run(app, host="0.0.0.0", port=8000)
