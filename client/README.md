Flutter Client

A Flutter-based client with light/dark theme, multi-language support, API integration, and embedded storage.

Prerequisites





Flutter 3.24+



Dependencies: http, yaml, shared_preferences

Features





Light/dark theme support.



Multi-language support (e.g., English, Russian).



API client for server communication.



Embedded storage for local data persistence.

Setup





Navigate to /client.



Install dependencies:

flutter pub get



Create config/client.yaml:

client:
  api:
    base_url: "http://localhost:8085"
    timeout: 5000
  theme:
    primary_color: "#FF5733"
    dark_mode: false
  language: "en"



Run the app:

flutter run

Notes





Update base_url in client.yaml if the server is hosted elsewhere.



Language resources are in /client/assets.
