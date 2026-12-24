👥 Team Directory App
    
    Browse, search and view team member profiles, built with Flutter and BLoC (Cubit).
    Flutter Dart BLoC Show Image
    Features • Screenshots • Architecture • Getting Started


📖 Overview

    Team Directory is a Flutter app that fetches user profiles from the JSONPlaceholder API and presents them in a searchable directory. It demonstrates a layered architecture, predictable state management and paginated data loading.



✨ Features

    Feature             	Description
    📇 Member Directory	    Responsive list with avatar, online status, name, email and phone
    🔍 Live Search	        Real-time filtering by name, email, phone, company and catchphrase
    ♾️ Infinite Scrolling	Loads more records as you reach the end of the list
    👤 Detailed Profiles	Dedicated screen with each member's full details
    ⚡ State Handling	    Clear loading, success and error states through UserCubit



🏗 Architecture

    UI, business logic, data access and networking are kept in separate layers.

    method calls
    states
    HTTP GET
    UI / Widgets
    UserCubit
    UserRepository
    UserService
    JSONPlaceholder


Project Structure

    lib/
    ├── cubit/          # State management (Cubit)
    ├── models/         # Data models and JSON serialization
    ├── repositories/   # Data abstraction layer
    ├── services/       # API integration
    ├── views/          # Detail and secondary screens
    ├── homepage.dart   # Member list and search
    └── main.dart       # App entry point and dependency wiring



🛠 Tech Stack

    Layer	            Technology
    Framework	        Flutter (Dart 3+)
    State Management	bloc, flutter_bloc
    Networking	        http
    UI	                Material Design 3
    Android Build	    Android Gradle Plugin 9.4.0+ with built-in Kotlin



🚀 Getting Started

    Prerequisites
    Flutter SDK (stable channel)
    Android Studio or VS Code with the Flutter and Dart extensions
    An emulator or physical device



Installation

    # Clone the repository
    git clone https://github.com/125utkarsh/<repository-name>.git
    cd <repository-name>
    
    # Install dependencies
    flutter pub get
    
    # Run the app
    flutter run



🗺 Roadmap

    [ ] Local caching and offline support
    [ ] Unit, Cubit and widget tests
    [ ] Dark mode
    [ ] Pull-to-refresh



🤝 Contributing

    Contributions are welcome.
    Fork the repository
    Create a branch (git checkout -b feature/your-feature)
    Commit your changes (git commit -m "Add your feature")
    Push the branch and open a pull request

📬 Contact

    Utkarsh Srivastava, Flutter Developer GitHub: @125utkarsh