# 🎤 Flutter Presentation App

An interactive, cross-platform presentation built with **Flutter** and **flutter_deck**.
This project demonstrates how to create dynamic, customizable slides using Flutter instead of traditional tools like PowerPoint.

---

## 🚀 Overview

This application is a **Flutter-based presentation system** where each slide is implemented as a widget.
It showcases the power of Flutter for building **interactive, animated, and cross-platform presentations**.

Key idea:

> One codebase → Web, Desktop, and Mobile presentations

---

## ✨ Features

* 📱 Cross-platform (Web, Windows, macOS)
* 🎨 Fully customizable UI using Flutter widgets
* ⚡ Smooth animations and transitions
* 🧩 Interactive slides (buttons, counters, etc.)
* ⌨️ Keyboard navigation support
* 🧱 Modular slide structure

---

## 🛠️ Technologies Used

* [Flutter](https://flutter.dev/)
* [Dart](https://dart.dev/)
* [flutter_deck](https://pub.dev/packages/flutter_deck)

---

## 📂 Project Structure

```
lib/
 ├── main.dart          # Entry point of the application
 ├── slides/            # (Optional) Folder for slide widgets
 └── widgets/           # Reusable components
```

---

## ⚙️ Installation & Setup

### 1. Clone the repository

```bash
git clone https://github.com/your-username/flutter-presentation.git
cd flutter-presentation
```

---

### 2. Install dependencies

```bash
flutter pub get
```

---

### 3. Run the project

#### 🌐 Web (Recommended)

```bash
flutter run -d web-server
```

#### 🖥️ Windows

```bash
flutter run -d windows
```

> ⚠️ Note: On Windows, you must enable **Developer Mode** to support symlinks:

```bash
start ms-settings:developers
```

---

## 🎮 Controls

* ➡️ Right Arrow → Next slide
* ⬅️ Left Arrow → Previous slide

---

## 🧱 How Slides Work

Each slide is implemented as a class extending:

```dart
FlutterDeckSlideWidget
```

Example:

```dart
class TitleSlide extends FlutterDeckSlideWidget {
  const TitleSlide()
      : super(
          configuration: const FlutterDeckSlideConfiguration(
            route: '/title',
            title: 'Title Slide',
          ),
        );

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'My Presentation',
        style: TextStyle(fontSize: 36),
      ),
    );
  }
}
```

---

## 🎯 Adding a New Slide

1. Create a new slide class
2. Add it to the `slides` list in `main.dart`

```dart
slides: const [
  TitleSlide(),
  NewSlide(),
]
```

---

## 🎨 Customization

You can customize:

* Themes
* Typography
* Layouts
* Animations
* Transitions

Since everything is built with Flutter, you have **full control over every pixel**.

---

## 🧪 Example: Interactive Slide

This project includes an example of an interactive slide using a counter:

* Demonstrates state management
* Shows real-time interaction
* Improves audience engagement

---

## ⚠️ Common Issues

### ❌ Symlink error (Windows)

```
Building with plugins requires symlink support
```

✅ Solution:

* Enable Developer Mode
* Restart terminal

---

### ❌ Parameter errors (flutter_deck)

If you see errors like:

```
No named parameter with the name 'shortcut'
```

👉 Make sure you're using a compatible version of `flutter_deck` and remove deprecated parameters.

---

## 🎓 Learning Objectives

This project helps understand:

* Flutter UI architecture
* Widget-based design
* Cross-platform development
* Interactive presentation design
* UX principles in technical presentations

---

## 🚀 Future Improvements

* Add animations between slides
* Include live code demos
* Integrate charts and data visualization
* Improve design system consistency
* Export presentation as video

---

## 📄 License

This project is for educational purposes.

---

## 👨‍💻 Author

Created as part of a **User Interfaces / HCI course project**.

---

## 💡 Final Note

Flutter presentations are not just slides —
they are **interactive experiences**.

---
