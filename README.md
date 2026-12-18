# labs-go

Go 학습을 위한 개인 프로젝트입니다.

이 프로젝트의 목표는 Go의 기본 문법을 익히고, 예제의 실행 결과를 테스트로 검증하면서 코드의 동작 원리를 이해하는 것입니다.

## 학습 자료

- [Go by Example](https://gobyexample.com/)
- [Learn Go with Tests 한국어판](https://miryang.gitbook.io/learn-go-with-tests)

## 기술 스택

- **언어 및 런타임**: Go 1.27.5
- **실행 및 테스트 자동화**: Make

## 로컬 실행

1. Go와 Make가 설치되어 있는지 확인합니다.
   ```sh
     go version
     make --version
   ```
2. 프로젝트 루트에서 예제 목록을 확인합니다.
   ```sh
     make list
   ```
3. 전체 예제를 경로명 순으로 실행합니다.
   ```sh
     make run
   ```
4. 특정 예제만 실행하려면 `EX`에 예제명을 지정합니다.
   ```sh
     make run EX=01-hello
   ```
5. 터미널에서 `01-hello`의 실행 결과를 확인합니다.
   ```text
     === src/01-basics/01-hello ===
     START
     Hello World !
     END
   ```

## 테스트

1. 프로젝트 루트에서 전체 테스트를 실행합니다.
   ```sh
     make test
   ```
2. 특정 예제만 테스트하려면 `EX`에 예제명을 지정합니다.
   ```sh
     make test EX=02-values
   ```
3. 터미널에서 테스트 결과를 확인합니다.
   - `Example` 테스트가 통과하면 `--- PASS: Example`이 표시됩니다.