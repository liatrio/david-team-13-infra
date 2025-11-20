openapi: 3.0.3
info:
  title: Hello World API
  version: 1.0.0

paths:
  /hello:
    get:
      x-amazon-apigateway-integration:
        type: aws
        httpMethod: POST
        uri: arn:aws:apigateway:${region}:lambda:path/2015-03-31/functions/${lambda_arn}/invocations
        passthroughBehavior: when_no_match
        responses:
          default:
            statusCode: "200"
            responseTemplates:
              application/json: |
                $input.json('$')
      responses:
        '200':
          description: Successful response
          content:
            application/json:
              schema:
                type: object
                properties:
                  message:
                    type: string
