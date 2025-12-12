from fastapi import FastAPI

app = FastAPI()

@app.post("/summarize")
def summarize(text: str):
    # 요약 로직 스텁:
    summary = "이것은 요약된 텍스트입니다."  # 실제로는 AI 모델을 사용
    return {"summary": summary}
