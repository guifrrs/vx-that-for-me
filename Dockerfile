FROM golang:1.27-alpine AS builder
WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /out/vx-that-for-me .

FROM gcr.io/distroless/static-debian12:nonroot
COPY --from=builder /out/vx-that-for-me /vx-that-for-me
ENTRYPOINT ["/vx-that-for-me"]
