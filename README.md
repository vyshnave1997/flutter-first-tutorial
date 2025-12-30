<div align="center">

# 📱 Flutter Learning Hub

### A comprehensive Flutter tutorial app covering basics to advanced topics

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)

![Flutter Learning Hub Banner](https://via.placeholder.com/800x200/02569B/FFFFFF?text=Flutter+Learning+Hub)

</div>

---

## 📖 About

**Flutter Learning Hub** is an interactive learning application designed to help developers master Flutter development. From basic widgets to advanced topics like state management, animations, and API integration, this app provides hands-on examples and real-world implementations.

---

## ✨ Features

### 📚 Comprehensive Learning Modules

- **Basic Widgets** - Text, Buttons, Images with styling examples
- **Advanced Widgets** - Row, Column, Stack, Wrap, Cards, and more
- **Input & Forms** - TextFields, validation, Date/Time pickers, and interactive controls
- **Lists & Grids** - ListView, GridView with dynamic data
- **Navigation** - Multiple navigation patterns and transitions
- **State Management** - setState, ValueNotifier, InheritedWidget examples
- **Animations** - Implicit, Explicit, and Hero animations
- **API Integration** - GET and POST requests with real APIs
- **Advanced Topics** - Streams, Futures, Keys, and best practices

### 🎨 Key Highlights

- ✅ **Clean Architecture** - Well-organized code structure
- ✅ **Interactive Examples** - Hands-on learning with working demos
- ✅ **Real-World Scenarios** - Practical implementations
- ✅ **Beautiful UI** - Modern Material Design interface
- ✅ **Code Comments** - Well-documented for easy understanding
- ✅ **Beginner Friendly** - Step-by-step progression

---

## 📱 Screenshots

<div align="center">

| Home Screen | Basic Widgets | Forms & Input |
|------------|---------------|---------------|
| ![Home](https://via.placeholder.com/250x500/02569B/FFFFFF?text=Home) | ![Widgets](https://via.placeholder.com/250x500/7C4DFF/FFFFFF?text=Widgets) | ![Forms](https://via.placeholder.com/250x500/00C853/FFFFFF?text=Forms) |

| Lists & Grids | Navigation | Animations |
|--------------|------------|------------|
| ![Lists](https://via.placeholder.com/250x500/FF6D00/FFFFFF?text=Lists) | ![Navigation](https://via.placeholder.com/250x500/00B8D4/FFFFFF?text=Navigation) | ![Animations](https://via.placeholder.com/250x500/DD2C00/FFFFFF?text=Animations) |

</div>

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (3.11.0 or higher)
- [Dart SDK](https://dart.dev/get-dart) (3.11.0 or higher)
- Android Studio / VS Code with Flutter extensions
- An emulator or physical device

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/vyshnave1997/flutter-learning-hub.git
   cd flutter-learning-hub
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

---

## 📂 Project Structure

```
lib/
├── main.dart                          # App entry point
└── pages/
    ├── basic_widgets_page.dart        # Text, Buttons, Images
    ├── advanced_widgets_page.dart     # Layout widgets
    ├── input_forms_page.dart          # Forms and inputs
    ├── list_grid_page.dart            # Lists and grids
    ├── navigation_page.dart           # Navigation examples
    ├── state_management_page.dart     # State management
    ├── animation_page.dart            # Animation examples
    ├── api_page.dart                  # API integration
    └── advanced_topics_page.dart      # Streams, Futures, Keys
```

---

## 🛠️ Technologies Used

- **Flutter** - UI framework
- **Dart** - Programming language
- **Material Design** - Design system
- **HTTP Package** - API calls
- **State Management** - setState, ValueNotifier, InheritedWidget

---

## 📚 Learning Path

### 1️⃣ **Beginner Level**
- Basic Widgets (Text, Button, Image)
- Layout Basics (Row, Column, Container)
- Simple Forms and Input

### 2️⃣ **Intermediate Level**
- Advanced Layouts (Stack, Wrap, Card)
- Lists and Grids
- Navigation and Routing
- State Management Basics

### 3️⃣ **Advanced Level**
- Complex State Management
- Animations and Transitions
- API Integration
- Streams and Futures
- Performance Optimization

---

## 🎯 What You'll Learn

### Widget Fundamentals
```dart
// Basic Text Widget
Text(
  'Hello Flutter',
  style: TextStyle(fontSize: 20, color: Colors.blue),
)

// Styled Button
ElevatedButton(
  onPressed: () {},
  child: Text('Click Me'),
)
```

### State Management
```dart
// Using setState
setState(() {
  counter++;
});

// Using ValueNotifier
ValueNotifier<int> counter = ValueNotifier<int>(0);
counter.value++;
```

### API Integration
```dart
// Fetching data
final response = await http.get(
  Uri.parse('https://api.example.com/data'),
);
final data = json.decode(response.body);
```

---

## 🤝 Contributing

Contributions are welcome! Here's how you can help:

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📝 Code Examples

Each page contains multiple examples:

- **20+ Widget Examples** with different configurations
- **10+ Form Input Types** with validation
- **5+ Navigation Patterns** including custom transitions
- **3+ State Management** approaches
- **15+ Animation Examples** from basic to advanced
- **API Integration** with GET and POST requests

---

## 🐛 Known Issues

- API page requires `http` package - add to `pubspec.yaml`
- Some animations may not work on older devices
- Date picker requires Material Design theme

---

## 📱 Tested On

- ✅ Android 8.0+
- ✅ iOS 12.0+
- ✅ Web (Chrome, Firefox, Safari)
- ✅ Windows Desktop
- ✅ macOS Desktop

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 👨‍💻 Author

**Vyshnave K**

- Portfolio: [vyshnave-portfolio.netlify.app](https://vyshnave-portfolio.netlify.app/)
- Email: [mail.vyshnave@gmail.com](mailto:mail.vyshnave@gmail.com)
- GitHub: [@vyshnave1997](https://github.com/vyshnave1997)
- LinkedIn: [Connect with me](#)

---

## 🙏 Acknowledgments

- Flutter Team for the amazing framework
- The Dart community for excellent resources
- All contributors who helped improve this project

---

## 📞 Support

If you found this project helpful, please give it a ⭐️!

For questions or support, please open an issue or contact me directly.

---

<div align="center">

### 🌟 Happy Learning! 🌟

Made with ❤️ using Flutter

![Flutter](https://img.shields.io/badge/Made%20with-Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)

</div>

---

## 🔗 Useful Links

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Flutter Widget Catalog](https://flutter.dev/docs/development/ui/widgets)
- [Flutter Cookbook](https://flutter.dev/docs/cookbook)
- [Pub.dev Packages](https://pub.dev)

---

## 📊 Project Stats

![GitHub stars](https://img.shields.io/github/stars/vyshnave1997/flutter-learning-hub?style=social)
![GitHub forks](https://img.shields.io/github/forks/vyshnave1997/flutter-learning-hub?style=social)
![GitHub watchers](https://img.shields.io/github/watchers/vyshnave1997/flutter-learning-hub?style=social)

---

<div align="center">

**[⬆ Back to Top](#-flutter-learning-hub)**

</div>
