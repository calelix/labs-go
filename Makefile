.PHONY: run test

run:
	go run ./src/01-basics

test:
	go test -v ./...
