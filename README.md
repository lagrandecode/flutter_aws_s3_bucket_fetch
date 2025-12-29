# Fetch Spring Boot AWS Images

A Flutter mobile application that fetches and displays student information with images from a Spring Boot backend API hosted on AWS.

## Overview

This application connects to a Spring Boot REST API to retrieve student data and displays their images in a beautiful grid layout. The images are stored on AWS and fetched dynamically from the backend.

## Features

- 📱 Cross-platform support (iOS, Android, Web, macOS, Windows, Linux)
- 🖼️ Grid view display of student images
- 🔄 Asynchronous data fetching with loading indicators
- 🎨 Modern UI with Material Design
- ⚡ HTTP-based API integration
- 🖼️ Image loading from AWS via backend API

## Prerequisites

Before you begin, ensure you have the following installed:

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (version 3.9.2 or higher)
- Dart SDK (comes with Flutter)
- Android Studio / Xcode (for mobile development)
- A running Spring Boot backend API at `http://localhost:8080`

## Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd fetch_springboot_aws_images
   ```

2. Install Flutter dependencies:
   ```bash
   flutter pub get
   ```

3. Update the API base URL (if needed):
   - Edit `lib/services/student_api.dart`
   - Modify the `baseUrl` constant to point to your Spring Boot backend

## Configuration

### API Configuration

The default API endpoint is set to `http://localhost:8080`. To change it, edit `lib/services/student_api.dart`:

```dart
static const String baseUrl = "YOUR_API_URL_HERE";
```

### Expected API Response Format

The application expects the Spring Boot API to return a JSON array of student objects:

```json
[
  {
    "id": "1",
    "name": "John Doe",
    "imageUrl": "https://aws-s3-bucket-url/image.jpg"
  },
  {
    "id": "2",
    "name": "Jane Smith",
    "imageUrl": "https://aws-s3-bucket-url/image2.jpg"
  }
]
```

## Running the Application

### Run on Connected Device/Emulator

```bash
flutter run
```

### Run on Specific Platform

```bash
# Android
flutter run -d android

# iOS (macOS only)
flutter run -d ios

# Web
flutter run -d chrome

# macOS
flutter run -d macos

# Windows
flutter run -d windows

# Linux
flutter run -d linux
```

### Build for Release

```bash
# Android APK
flutter build apk

# iOS
flutter build ios

# Web
flutter build web

# macOS
flutter build macos

# Windows
flutter build windows

# Linux
flutter build linux
```

## Project Structure

```
lib/
├── main.dart                 # Application entry point and UI
├── model/
│   └── student.dart         # Student data model
└── services/
    └── student_api.dart     # API service for fetching student data
```

## Technologies Used

- **Flutter** - Cross-platform UI framework
- **Dart** - Programming language
- **http** - HTTP client package for API calls
- **Spring Boot** - Backend API (external)
- **AWS S3** - Image storage (via backend)

## Dependencies

- `flutter` - Flutter SDK
- `cupertino_icons` - iOS-style icons
- `http: ^1.6.0` - HTTP client for API requests

## How It Works

1. The app initializes and calls `StudentApi.fetchStudents()`
2. An HTTP GET request is made to `http://localhost:8080/api/students`
3. The response is parsed into `Student` model objects
4. A `GridView` displays the student images in a 2-column grid
5. Images are loaded asynchronously from the URLs provided in the API response

## Troubleshooting

### Connection Issues

If you encounter connection errors:

1. **Ensure the Spring Boot backend is running** on `http://localhost:8080`
2. **Check network permissions** in your app's configuration
3. **Verify the API endpoint** is correct in `student_api.dart`
4. **For Android emulator**, use `http://10.0.2.2:8080` instead of `localhost`
5. **For iOS simulator**, `localhost` should work, but you may need to use your machine's IP address

### Image Loading Issues

- Ensure image URLs are accessible and valid
- Check AWS S3 bucket permissions for image access
- Verify CORS settings if loading images from a different domain

## Development

### Running Tests

```bash
flutter test
```

### Code Analysis

```bash
flutter analyze
```

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For issues and questions, please open an issue in the repository.
