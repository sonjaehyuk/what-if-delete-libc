# C 라이브러리 파일을 지웠을 때 무슨 일이 일어날까요?

> [!CAUTION]
> 컨테이너, 가상 머신 공간이 아닌 이상 따라하지 마십시오.

## 따라해보기
1. 컨테이너 이미지를 빌드합니다.
```shell
docker build -t demo1:latest .
```

2. 컨테이너를 생성하고 결과를 지켜봅시다.
```shell
docker run --rm -it demo1
```


## 결과
```
[python] 정상 실행:
python is alive

[java] 정상 실행:
openjdk version "17.0.17" 2025-10-21
OpenJDK Runtime Environment (build 17.0.17+10-Debian-1deb12u1)
OpenJDK 64-Bit Server VM (build 17.0.17+10-Debian-1deb12u1, mixed mode, sharing)

python 이 어떤 라이브러리에 의존하는지 확인:
	linux-vdso.so.1 (0x00007f4b6400f000)
	libm.so.6 => /lib/x86_64-linux-gnu/libm.so.6 (0x00007f4b63f25000)
	libz.so.1 => /lib/x86_64-linux-gnu/libz.so.1 (0x00007f4b63f06000)
	libexpat.so.1 => /lib/x86_64-linux-gnu/libexpat.so.1 (0x00007f4b63edb000)
	libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007f4b63cf9000)
	/lib64/ld-linux-x86-64.so.2 (0x00007f4b64011000)

java도 마찬가지:
	linux-vdso.so.1 (0x00007f8cd9a79000)
	libz.so.1 => /lib/x86_64-linux-gnu/libz.so.1 (0x00007f8cd9a4b000)
	libjli.so => not found
	libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007f8cd9869000)
	/lib64/ld-linux-x86-64.so.2 (0x00007f8cd9a7b000)
```

Python, Java 모두 libc.so.6라는 파일에 의존성이 있군요. 이는 C언어 표준 라이브러리 파일을 의미합니다.

```
/lib/x86_64-linux-gnu/libc.so.6 를 지워보겠습니다.
완료.
```

지워봤습니다.

```
이제 다시 python을 실행해 보면?
python3: error while loading shared libraries: libc.so.6: cannot open shared object file: No such file or directory
python 종료 코드: 127

java는 다를까요?
java: error while loading shared libraries: libc.so.6: cannot open shared object file: No such file or directory
java 종료 코드: 127

이제부터는 sh까지 포함해서 새로운 프로세스 만드는 건 전부 위험한 상태입니다.
```

앗, Python, Java 모두 작동이 안 됩니다. **망했어요.**

---

> 잠깐만요, 셸 프로세스는 어떻게 살아있는 건가요?

파일을 지워도 아직 파일을 참조하는(정확히는 File descriptor table에서 해당 inode를 가리키는 항목이 있는) 프로세스가 있으면 파일을 지우지 않고 단순 이름 연결만 해제하는 식으로 작동하기에 살아있습니다. 하지만 셸을 끄는 순간 정말 시스템이 붕괴합니다...