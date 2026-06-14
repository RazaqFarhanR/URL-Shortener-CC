# Build stage
FROM golang:1.22-alpine AS build
WORKDIR /src
COPY . .
RUN go build -tags netgo -ldflags '-s -w' -o /app .

# Final stage
FROM alpine:3.20
WORKDIR /
COPY --from=build /app /app
EXPOSE 5000
CMD ["/app"]
