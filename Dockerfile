# 第一阶段：编译 Go 程序
FROM golang:1.24 AS builder

WORKDIR /app

COPY go.mod ./
RUN go mod download

COPY . .

RUN CGO_ENABLED=0 GOOS=linux go build \
    -o /server ./cmd/server

# 第二阶段：运行 Go 程序
FROM alpine:3.22

WORKDIR /app

COPY --from=builder /server ./server

EXPOSE 8080

ENTRYPOINT ["./server"]