# Multi-stage build for AWS Lambda Go container
# Stage 1: Build the Go binary
FROM golang:1.25 AS build

WORKDIR /app

# Copy go mod files
COPY go.mod go.sum ./

# Download dependencies
RUN go mod download

# Copy source code
COPY main.go ./

# Build the Go binary with Lambda optimizations
# -tags lambda.norpc reduces package size by excluding deprecated RPC components
RUN CGO_ENABLED=0 GOOS=linux GOARCH=arm64 go build -tags lambda.norpc -o main main.go

# Stage 2: Create the Lambda runtime image using AWS-provided base image
FROM public.ecr.aws/lambda/provided:al2.2025.10.29.20-arm64

# Copy the binary from the build stage
COPY --from=build /app/main ./main

# Set the entrypoint to the Go binary
ENTRYPOINT [ "./main" ]
