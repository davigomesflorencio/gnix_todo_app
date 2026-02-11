<div>
<img src="./screenshots/0.jpeg" alt="drawing" style="width:auto;"/>
</div>

# Gnix Todo App 📝

A modern, elegant, and customizable To-Do application built with **SwiftUI** and powered by **Core Data**.

## ✨ Features

- **Core Data Persistence**: Your tasks are securely saved locally on your device.
- **Customizable Themes**: Choose from multiple color themes to personalize your experience.
- **Dynamic App Icons**: Change the application icon directly from the settings menu.
- **Task Prioritization**: Categorize tasks by priority (High, Normal, Low) with visual indicators.
- **Modern Interface**: Clean and intuitive UI with smooth animations and haptic feedback.
- **Multi-device Support**: Optimized for both iPhone and iPad.

## 🚀 Technologies

- **Language**: [Swift](https://developer.apple.com/swift/)
- **UI Framework**: [SwiftUI](https://developer.apple.com/xcode/swiftui/)
- **Database**: [Core Data](https://developer.apple.com/documentation/coredata)
- **Architecture**: MVVM-inspired structure with EnvironmentObjects and @FetchRequest.

## 📁 Project Structure

```text
gnix_todo_app/
├── gnix_todo_app/
│   ├── Assets.xcassets     # App icons and color assets
│   ├── Theme/              # Theme models and settings
│   ├── View/               # SwiftUI Views (ContentView, Settings, etc.)
│   ├── Persistence.swift   # Core Data stack configuration
│   ├── IconNames.swift     # Alternate icon management
│   └── Todo_App.xcdatamodeld # Core Data Model
└── gnix_todo_app.xcodeproj # Xcode Project
```

## 🛠️ Setup Instructions

1. **Clone the repository**:
   ```bash
   git clone https://github.com/yourusername/gnix_todo_app.git
   ```
2. **Open the project**:
   Open `gnix_todo_app.xcodeproj` in Xcode.
3. **Run the app**:
   Select your preferred simulator or physical device and press `Cmd + R`.

## 🎨 Theme & Icon Customization

Navigate to the **Settings** menu by tapping the paintbrush icon on the main screen. From there, you can:

- Select a new **Theme Color** that reflects across the entire UI.
- Pick a new **App Icon** from the available selection to change how the app looks on your home screen.

---

_Created with ♡ by Davi Gomes Florencio._
