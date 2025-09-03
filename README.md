# APP start

Quick Start Project: Go Server & Flutter Client
This project consists of a Go-based server and a Flutter-based client, implementing an API, logging, YAML configuration, light/dark theme support, multi-language support, and embedded storage.
Prerequisites

Go 1.21+
Flutter 3.24+
PostgreSQL
YAML parser (e.g., gopkg.in/yaml.v3 for Go, yaml for Flutter)

Project Structure

/server: Go server with API, logging, and YAML config.
/client: Flutter client with UI, theme, multi-language, and API integration.
/config: Configuration files for server and client.

Features

Server:
RESTful API.
Logging with configurable log levels.
YAML configuration for host, port, and database.
PostgreSQL database integration.


Client:
Light/dark theme support.
Multi-language support (e.g., English, Russian).
API client for server communication.
Embedded storage for local data persistence.



Setup Instructions
Server Setup

Navigate to /server.
Install dependencies:go mod tidy


Create config/server.yaml (see example below).
Run the server:go run main.go



Client Setup

Navigate to /client.
Install dependencies:flutter pub get


Create config/client.yaml (see example below).
Run the Flutter app:flutter run



Configuration Examples
Server Configuration (config/server.yaml)
server:
  host: "localhost"
  port: 8085
  database:
    url: "postgres://user:password@localhost:5432/mydb"
    max_connections: 100
  log_level: "info"

Client Configuration (config/client.yaml)
client:
  api:
    base_url: "http://localhost:8085"
    timeout: 5000
  theme:
    primary_color: "#FF5733"
    dark_mode: false
  language: "en"

Running the Project

Start the server: cd server && go run main.go.
Launch the client: cd client && flutter run.
Access the app on your device/emulator and interact with the server via the API.

Notes

Ensure PostgreSQL is running and the database URL is correct.
Update client.yaml with the correct base_url if the server is hosted elsewhere.
Multi-language support requires language resource files in /client/assets.

