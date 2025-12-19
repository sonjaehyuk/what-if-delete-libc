#!/bin/sh
set -e

echo "C 라이브러리 파일 하나 지운다고 뭐가 달라질까요?"
echo
echo "[python] 정상 실행:"
python3 -c 'print("python is alive")'
echo

echo "[java] 정상 실행:"
java -version || true
echo

echo "python 이 어떤 라이브러리에 의존하는지 확인:"
ldd "$(command -v python3)" | sed -n '1,10p'
echo
echo "java도 마찬가지:"
ldd "$(command -v java)" | sed -n '1,10p'
echo

LIBC_PATH="/lib/x86_64-linux-gnu/libc.so.6"
echo "$LIBC_PATH 를 지워보겠습니다."
mv "$LIBC_PATH" "${LIBC_PATH}.bak"
echo "완료."
echo

echo "이제 다시 python을 실행해 보면?"
set +e
python3 -c 'print("still alive?")'
PY_STATUS=$?
echo "python 종료 코드: $PY_STATUS"
echo

echo "java는 다를까요?"
java -version
JAVA_STATUS=$?
echo "java 종료 코드: $JAVA_STATUS"
echo

echo "이제부터는 sh까지 포함해서 새로운 프로세스 만드는 건 전부 위험한 상태입니다."
echo "컨테이너, 가상 머신 공간이 아닌 이상 따라하지 마십시오."

