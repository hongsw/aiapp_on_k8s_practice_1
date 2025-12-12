import streamlit as st

st.title("AI 요약기")
text = st.text_area("입력")
if st.button("요약"):
    # 요약 로직:
    summary = "입력된 텍스트의 요약 결과입니다."  # 실제로는 AI 모델 사용
    st.write(f"요약: {summary}")
