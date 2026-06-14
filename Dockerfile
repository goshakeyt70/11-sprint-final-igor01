FROM golang:1.26 AS builder

WORKDIR /app

COPY go.mod .
COPY go.sum .

RUN go mod download

COPY . .

RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -ldflags="-s -w" -o my_app .

FROM debian:bookworm-slim

WORKDIR /app

COPY --from=builder /app/my_app .
COPY --from=builder /app/tracker.db .

CMD ["./my_app"]

