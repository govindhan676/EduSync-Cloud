# 🚀 EduSync Cloud

A Cloud-Based Student Management System developed using **ESP32**, **Adafruit IO Cloud**, and **Flutter**.

The system allows real-time student data synchronization between cloud storage and a Flutter mobile application.

---

## 📌 Project Overview

EduSync Cloud is an IoT-based cloud application where student records are uploaded to Adafruit IO Cloud and automatically displayed in a Flutter mobile application.

This project demonstrates:

- IoT Cloud Integration
- REST API Communication
- Flutter Mobile Development
- Real-Time Data Synchronization
- Cloud-Based Database Management

---

## 🏗️ System Architecture

```text
ESP32
  ↓
Adafruit IO Cloud
  ↓
REST API
  ↓
Flutter Mobile App
```

---

## ✨ Features

### Cloud Features

- Real-Time Cloud Synchronization
- Adafruit IO Cloud Storage
- Automatic Data Updates
- Cloud Data History

### Mobile Application Features

- Student Data Viewer
- Search by Student ID
- Swipe Navigation
- Auto Refresh
- Mobile Responsive UI
- Cloud Status Monitoring

### User Interface

- Modern Dashboard Design
- Student Information Cards
- Clean Navigation
- Dark Theme Interface

---

## 📱 Application Screens

### Dashboard

Displays:

- Total Students
- Cloud Status
- Student Records

### Search System

Users can search:

- Student ID

### Swipe Navigation

Users can:

- View next student
- View previous student
- Browse all records

---

## 🛠️ Technologies Used

### Hardware

- ESP32 Development Board

### Cloud Platform

- Adafruit IO

### Mobile Development

- Flutter
- Dart

### Networking

- REST API
- HTTP Requests

### Development Tools

- VS Code
- Git
- GitHub

---

## 📂 Project Structure

```text
lib/
 ├── main.dart

assets/
 └── images/

android/
ios/
web/
windows/
linux/
macos/

pubspec.yaml
README.md
```

---

## ⚙️ Installation

### Clone Repository

```bash
git clone https://github.com/govindhan676/EduSync-Cloud.git
```

### Open Project

```bash
cd EduSync-Cloud
```

### Install Dependencies

```bash
flutter pub get
```

### Run Project

```bash
flutter run
```

---

## 🔐 Configuration

Before running the project, replace:

```dart
final String aioKey = "YOUR_AIO_KEY";
```

with your own Adafruit IO Key.

Never upload your private API keys to GitHub.

---

## 📊 Data Format

Student data is stored in Adafruit IO using:

```text
ID|NAME|DEPARTMENT|PHONE
```

Example:

```text
101|Govindhan|ECE|9080997576
```

---

## 🎯 Future Improvements

- Student Photo Support
- Department Filtering
- Admin Dashboard
- QR Code Integration
- PDF Export
- Firebase Integration
- Notifications
- Analytics Dashboard

---

## 💡 Learning Outcomes

Through this project, I learned:

- Flutter Application Development
- Cloud Data Management
- REST API Integration
- IoT System Design
- GitHub Version Control
- Mobile UI Development

---

## 👨‍💻 Author

**Govindhan S**

B.E Electronics and Communication Engineering

Suguna College of Engineering

Coimbatore, Tamil Nadu, India

---

## ⭐ Support

If you found this project useful:

⭐ Star this repository

🍴 Fork this repository

📢 Share with others

---

## 📄 License

This project is created for educational and learning purposes.
