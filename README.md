# Student Hub

A Flutter app that brings a student's campus life into one place: courses, course details, and live campus announcements.

## Features

- 4 screens with go_router navigation and a route guard (Home is not reachable without login)
- Login form with validation using Form, TextFormField and GlobalKey<FormState>
- Courses grid with a details screen, data passed between screens
- Live announcements from a REST API with loading, error and empty states plus retry
- Session persistence with shared_preferences
- Light and dark themes built from a single ThemeData
- Custom app logo registered as an asset

## Screens

1. Welcome
2. Login
3. Home (courses + announcements)
4. Course details

## Packages used

- go_router: navigation and route guard
- flutter_riverpod: state management
- dio: HTTP client
- shared_preferences: local storage

## Project structure

    lib/
      models/
      providers/
      router/
      screens/
      services/
      theme/

      
## Screenshots


      
<img width="1920" height="1029" alt="Screenshot (6) - Copy - Copy" src="https://github.com/user-attachments/assets/c60c1317-ed79-4e61-b894-b51d3cd7590a" />
<img width="1920" height="1017" alt="Screenshot (5)" src="https://github.com/user-attachments/assets/384595db-28a9-4bfb-89d5-6369706fa6da" />
<img width="1920" height="1027" alt="Screenshot (4)" src="https://github.com/user-attachments/assets/1bf3eab4-537e-4a71-8cda-7c31d5f44886" />
<img width="1920" height="1029" alt="Screenshot (3) - Copy - Copy" src="https://github.com/user-attachments/assets/b9a6502c-af35-449d-aa14-329e6c21a255" />


## Getting started

    flutter pub get
    flutter run -d chrome

## Author

Ahmed Saber Mohamed
