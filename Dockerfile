FROM golang:1.27.5-alpine AS build
WORKDIR /src
COPY go.mod go.sum ./
COPY main.go ./
COPY internal/ ./internal/
RUN CGO_ENABLED=0 go build -o /src/main .

FROM alpine:3.25.1
COPY --from=build /src/main /app/main
WORKDIR /app
USER 65532:65532
CMD [ "./main" ]
