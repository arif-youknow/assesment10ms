## Getting Started

Follow these steps to clone and run the project locally.

### Prerequisites

Make sure you have installed:

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- [Git](https://git-scm.com/downloads)

Verify your Flutter installation:

```bash
flutter doctor
```

### 1. Clone the Repository

```bash
git clone <REPOSITORY_URL>
```

Navigate to the project directory:

```bash
cd assesment10ms
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Run the Application

```bash
flutter run
```

Flutter will detect available devices. Select your preferred device when prompted.

## Notes

- The application uses a mock API, so no external backend server is required.
- Notice data is loaded through the local mock API implementation.
- Read status is persisted locally using SharedPreferences.
- English and Bangla language switching is supported within the application.
