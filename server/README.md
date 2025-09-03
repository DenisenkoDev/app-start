Go Server

A Go-based server using Gin framework and Ent schemas for ORM, with API, logging, and YAML configuration.

Prerequisites





Go 1.21+



PostgreSQL



Dependencies: github.com/gin-gonic/gin, entgo.io/ent, gopkg.in/yaml.v3

Features





RESTful API with Gin.



Ent schemas for database ORM.



Logging with configurable levels.



YAML configuration for host, port, and database.

Setup





Navigate to /server.



Install dependencies:

go mod tidy



Create config/server.yaml:

server:
  host: "localhost"
  port: 8085
  database:
    url: "postgres://user:password@localhost:5432/mydb"
    max_connections: 100
  log_level: "info"



Generate Ent schemas:

go run entgo.io/ent/cmd/ent generate ./ent/schema



Run the server:

go run main.go

Notes





Ensure PostgreSQL is running and the database URL is correct.



API endpoints are defined in routes.go.
