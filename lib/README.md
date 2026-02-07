# Manam

A Flutter application designed with a robust architecture and modern UI components.

## Features

- **Backend Integration**: Powered by [Supabase](https://supabase.com/) for authentication and database services.
- **State Management**: Utilizes `flutter_bloc` and `hydrated_bloc` for predictable and persistent state management.
- **Localization**: Fully supported multi-language interface (English & Arabic) using `easy_localization`.
- **Responsive UI**: Built with `flutter_screenutil` to ensure pixel-perfect layout across different screen sizes.
- **Immersive Experience**: Configured for immersive sticky mode and locked to portrait orientation.
- **Utilities**:
  - **Speech Recognition**: Integrated `speech_to_text`.
  - **Connectivity**: Real-time network status checks with `connectivity_plus`.
  - **Media**: Image picking and caching capabilities.
  - **UI Components**: Includes `avatar_glow`, `table_calendar`, and `awesome_dialog`.

## Getting Started

### Prerequisites

- Flutter SDK `^3.9.0`
- Dart SDK

### Installation

1. **Clone the repository:**

   ```bash
   git clone https://github.com/yourusername/manam.git
   ```

2. **Navigate to the project directory:**

   ```bash
   cd manam
   ```

3. **Install dependencies:**

   ```bash
   flutter pub get
   ```

4. **Run the application:**
   ```bash
   flutter run
   ```

## Configuration

### Supabase

The app is configured to connect to a Supabase instance. The configuration is currently located in `lib/main.dart`.

> **Security Note**: Before deploying to production, ensure that your API keys and URLs are secured, preferably using environment variables (e.g., `flutter_dotenv`) or build configurations, rather than hardcoding them in `main.dart`.

### Localization

Localization assets are stored in `assets/l10n/`.

- `en` (English) - Fallback locale
- `ar` (Arabic)

## Project Structure

- **`lib/`**: Main application code.
  - **`Core/`**: Theme definitions (`AppThemes`) and core utilities.
  - **`Presentation/`**: UI screens (e.g., `SplashView`) and widgets.
- **`assets/`**:
  - **`images/`**: Application images.
  - **`fonts/`**: Custom fonts (e.g., Lilita).
  - **`l10n/`**: JSON files for translation.

## Dependencies

Check `pubspec.yaml` for the complete list of packages and versions used in this project.
