# Stage 1: Build MinIO from source
FROM golang:1.24-alpine AS builder

WORKDIR /app

# Copy all source code
COPY . .

# Build the MinIO binary
RUN go build -o minio .

# Stage 2: Minimal runtime image
FROM alpine:3.18

# Add certificates for HTTPS
RUN apk add --no-cache ca-certificates

# Copy binary from builder stage
COPY --from=builder /app/minio /usr/local/bin/minio

# Expose API and WebUI ports
EXPOSE 9000 9001

# Set entrypoint
ENTRYPOINT ["minio"]

# Default command
CMD ["server", "/data", "--console-address", ":9001"]