#!/bin/bash

echo "=== 1차시: AI 서비스 배포 전체 그림 실습 스크립트 ==="
echo "기본 환경 검증 및 개념 이해"
echo

echo "Step 1: Python 버전 확인"
python3 --version
echo

echo "Step 2: Docker 버전 확인"
docker version --format "Client: {{.Client.Version}}" 2>/dev/null || echo "Docker not running"
echo

echo "Step 3: kubectl 버전 확인"
kubectl version --client --short
echo

echo "Step 4: 예제 Dockerfile 검증"
echo "Dockerfile 내용:"
cat Dockerfile
echo

echo "Step 5: 예제 Python 앱 검증"
echo "main.py 내용 (처음 10줄):"
head -10 main.py
echo

echo "Step 6: 예제 Streamlit 앱 검증"
echo "app.py 내용 (처음 10줄):"
head -10 app.py
echo

echo "Step 7: 컨테이너 빌드 시뮬레이션"
echo "Docker build 명령어: docker build -t ai-service-demo ."
echo "(실제 빌드는 환경에 따라 실행)"
echo

echo "=== 실습 완료 ==="
echo "1차시 기본 개념 및 환경 준비 완료"
echo "다음 차시부터 실제 쿠버네티스 실습 진행"
