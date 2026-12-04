# Lean으로 배우는 증명가능한 프로그래밍

온라인 교재 『[Lean으로 배우는 증명가능한 프로그래밍](http://books.joonion.com/lean-for-proofs)』를 위한 예제, 연습문제의 실습 코드 저장소입니다.

## 실습 시작하기

1. VS Code와 공식 Lean 4 확장을 설치합니다. [Lean 설치 안내](https://lean-lang.org/install/)

2. 터미널에서 저장소를 복제합니다.

   ```sh
   git clone https://github.com/joonion/lean-for-proofs-codes.git
   ```

3. VS Code에서 **File → Open Folder…**를 선택하고 복제한 `lean-for-proofs-codes` 폴더를 엽니다. 이 폴더에 `lean-toolchain`과 `lakefile.toml`이 있으며, `lean-toolchain`이 실습에 사용할 Lean 버전을 지정합니다.

4. `LeanForProofs/Chapter01/Section02/Subsection03.lean`을 열고 `#print "Hello, Lean!"` 줄에 커서를 놓아 Lean InfoView에서 메시지를 확인합니다.

## 전체 빌드

복제한 저장소의 루트에서 다음 명령을 실행합니다.

```sh
lake exe cache get
lake build
```

첫 명령은 컴파일된 Mathlib 파일을 내려받습니다. 두 번째 명령은 예제, 연습문제 시작 코드, 부록 D 해설을 빌드합니다. 연습문제 시작 코드의 `sorry`는 경고로 표시됩니다.

## Mathlib와 CSLib 사용하기

Lean, Mathlib, CSLib 버전은 모두 `v4.36.0`입니다. CSLib를 처음 사용할 때는 저장소 루트에서 `lake build Cslib`를 실행합니다. 새 `.lean` 파일에서 두 라이브러리를 함께 사용하려면 파일 맨 위에 다음과 같이 씁니다.

```lean
module

import Mathlib
import Cslib
```

## 실습 파일 찾기

- `LeanForProofs/`에는 장·절·소절별 예제와 연습문제 시작 코드가 있습니다.
- `Appendix/AppendixD/`에는 부록 D의 연습문제 해설 코드가 있습니다. `Solutions01.lean`은 1장 연습문제의 해설입니다.

## 라이선스

실습 코드는 [Apache License 2.0](LICENSE)에 따라 배포합니다. 외부 코드의 출처와 저작권 고지는 [NOTICE](NOTICE)에 수록합니다.
