# syntax=docker/dockerfile:1
FROM golang:1.22-alpine AS builder
WORKDIR /src
COPY server/go.mod server/go.sum ./server/
WORKDIR /src/server
RUN go mod download
COPY server/ /src/server/
RUN CGO_ENABLED=0 GOOS=linux go build -o /out/api ./main.go

FROM alpine:3.20
WORKDIR /app
COPY --from=builder /out/api /app/api
ENV PORT=8080
EXPOSE 8080
CMD ["/app/api"]

