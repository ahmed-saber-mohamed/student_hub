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

## Getting started

    flutter pub get
    flutter run -d chrome

## Author

Ahmed Saber Mohamed
