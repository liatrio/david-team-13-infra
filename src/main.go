package main

import (
	"context"

	"github.com/aws/aws-lambda-go/events"
	"github.com/aws/aws-lambda-go/lambda"
)

// HelloResponse represents the JSON response for non-proxy integration
type HelloResponse struct {
	Message string `json:"message"`
}

// HelloHandler handles the /hello endpoint
func HelloHandler(ctx context.Context, request events.APIGatewayProxyRequest) (HelloResponse, error) {
	// For non-proxy integration, we return just the data
	response := HelloResponse{
		Message: "Hello World",
	}

	return response, nil
}

func main() {
	lambda.Start(HelloHandler)
}
