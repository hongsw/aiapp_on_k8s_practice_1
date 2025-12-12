# 1차시: AI 서비스 배포 전체 그림

## 학습 목적
- AI 요약 서비스의 완전한 아키텍처 이해 (Streamlit + FastAPI + Kubernetes)
- 컨테이너화와 쿠버네티스의 필요성 파악
- 마이크로서비스 아키텍처 개념 습득
- 클라우드 기반 배포 전략 이해

## 준비사항
- Python 3.11 이상 설치
- Docker desktop 실행
- kubectl 명령어 설치
- Git이 설치되어 있는지 (선택 사항)

## 실습 실행 방법

### 자동화된 실습 스크립트 사용 (추천)
```bash
# 실행 권한 부여
chmod +x run.sh

# 단계별 실습 자동 실행
./run.sh
```
스크립트는 환경 검증 및 기본 개념 이해를 위한 단계로 진행되며, 각 단계마다 설명과 명령어가 실행됩니다.

### 수동 실행 방법

#### 1. 기본 환경 확인
```bash
# Python 버전 확인
python3 --version

# Docker 상태 확인
docker version

# kubectl 설체 확인
kubectl version --client
```

#### 2. 예제 파일 검증
```bash
# Dockerfile 내용 확인
cat Dockerfile

# FastAPI 앱 구조 확인
head -10 main.py

# Streamlit 앱 구조 확인
head -10 app.py

# 의존성 파일 확인
cat requirements.txt
```

#### 3. 로컬 테스트 예시
```bash
# FastAPI 설치 및 실행
pip install fastapi uvicorn
uvicorn main:app --reload

# Streamlit 설치 및 실행 (다른 터미널)
pip install streamlit
streamlit run app.py
```

#### 4. 컨테이너 빌드 준비
```bash
# 이미지 빌드
docker build -t ai-service-demo .

# 로컬 컨테이너 실행
docker run -p 8000:80 ai-service-demo
```

## 주요 개념
- **컨테이너화**: 애플리케이션 러닝타임을 포함한 패키징
- **마이크로서비스**: 독립적으로 배포 가능한 작은 서비스들
- **쿠버네티스**: 컨테이너 오케스트레이션 플랫폼
- **FastAPI**: 현대적인 Python 웹 API 프레임워크
- **Streamlit**: 빠른 웹 앱 개발을 위한 프레임워크

## 3계층 아키텍처 이해
- **Presentation Tier**: Streamlit (프론트엔드)
- **Application Tier**: FastAPI (백엔드 API)
- **Data Tier**: AI 모델 (추후 확장)

## 슬라이드 핵심 포인트
- 컨테이너의 필요성: 환경 불일치 문제 해결
- Kubernetes의 역할: 자동화된 컨테이너 관리
- 마이크로서비스 장점: 독립적 배포/확장
- AI 서비스 배포의 전체 흐름 이해

## 실습 완료 체크리스트
- [ ] 기본 개발 환경 확인 완료
- [ ] 예제 코드 구조 파악
- [ ] 컨테이너 개념 이해
- [ ] Kubernetes 기본 명령어 익숙해짐
- [ ] 다음 실습을 위한 준비 완료

## 참고 자료
- [FastAPI 공식 문서](https://fastapi.tiangolo.com/)
- [Streamlit 공식 문서](https://docs.streamlit.io/)
- [Docker 공식 문서](https://docs.docker.com/)
- [Kubernetes 공식 문서](https://kubernetes.io/docs/)

## 다음 차시 예고
2차시: 환경 구축 및 첫 Pod 생성 - 실제 Kubernetes 클러스터 구축 시작
