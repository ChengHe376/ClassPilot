# ClassPilot

ClassPilot is a Flutter-based academic planning mobile application designed for university students. The app helps students manage their courses, assignments, deadlines, study notes, note images, and overdue reminders in one local Android application.

The main goal of ClassPilot is to provide a focused academic planner that is simpler than a general calendar app and more suitable for course-based study management.

---

## 1. Project Overview

Many university students manage academic information across different tools, such as calendar apps, reminder apps, timetable screenshots, course websites, and handwritten notes. This makes it easy to miss assignment deadlines, lose study materials, or forget which tasks are urgent.

ClassPilot solves this problem by combining course management, assignment deadline tracking, study notes, local image attachments, search, filtering, and reminder-style overdue notifications in one mobile app.

The current version is designed as a local-first Android application. All course, assignment, note, and notification data is stored locally on the device using Hive.

---

## 2. Main Features

### 2.1 Course Management

Users can create and manage course records.

Each course includes:

- Course name
- Course description
- Course duration
- Course schedule
- Course instructor

Users can view all courses from the home page and course page. Each course can be opened to access course details and add related assignments or notes.

---

### 2.2 Assignment Management

Users can create assignments under a specific course.

Each assignment includes:

- Assignment name
- Description
- Estimated duration
- Due date
- Due time

Assignments are stored locally and grouped by course. The app combines due date and due time into a complete deadline value, which allows accurate sorting and countdown calculation.

---

### 2.3 Assignment Sorting

Assignments are sorted by due date and due time. This allows users to view tasks in chronological order, from the nearest deadline to later deadlines.

This improves the app's usefulness as a deadline-oriented academic planner.

---

### 2.4 Countdown Timer

Each assignment displays a countdown timer before the deadline.

The countdown shows the remaining:

- Hours
- Minutes
- Seconds

If the deadline has passed, the app displays a deadline-passed status.

---

### 2.5 Upcoming Deadlines on Home Page

The home page includes an Upcoming Deadlines section.

This section shows the nearest upcoming assignments, allowing students to quickly identify urgent academic tasks when they open the app.

The upcoming deadline cards include:

- Assignment name
- Course name
- Due date and time
- Remaining time

Users can tap an upcoming deadline to open its assignment detail page.

---

### 2.6 Assignment Search and Filtering

The Assignments page supports search and filtering.

Users can search assignments by:

- Assignment name
- Description
- Duration

Users can also filter assignments by:

- All
- Upcoming
- Overdue

Search and filtering can be used together, helping students quickly find specific tasks or focus on urgent deadlines.

---

### 2.7 Assignment Deletion

Users can delete assignments from the assignment detail page.

Before deletion, the app shows a confirmation dialog to prevent accidental deletion.

When an assignment is deleted, the related overdue notification is also removed from local storage to keep the app data consistent.

---

### 2.8 Study Notes

Users can create study notes under a specific course.

Each note includes:

- Note title
- Description
- Section name
- Reference books or reference materials

Notes are grouped by course and stored locally using Hive.

---

### 2.9 Local Note Image Attachment

Users can attach an image to a note.

The image is selected from the device gallery. After selection, the app copies the image into the application document directory and stores the local image path with the note record.

The note detail page can then load and display the saved image from the local file path.

This feature can be used for:

- Lecture screenshots
- Handwritten notes
- Whiteboard photos
- Reference images
- Study diagrams

This is a local image attachment feature, not a cloud upload feature.

---

### 2.10 Note Deletion

Users can delete notes from the note detail page.

Before deletion, the app shows a confirmation dialog. After confirmation, the note is removed from local Hive storage.

---

### 2.11 Course Deletion

Users can delete a course from the course detail page.

When a course is deleted, the app also deletes related assignments and notes under that course. This prevents orphaned records from remaining in local storage.

---

### 2.12 In-App Overdue Notifications

ClassPilot includes an in-app overdue notification list.

When an assignment becomes overdue, the app can store it as an overdue notification. Users can view overdue assignment reminders from the Notifications page.

The current notification feature is an in-app reminder list, not a system-level Android push notification.

---

### 2.13 Local Data Persistence

ClassPilot uses Hive for local storage.

The following data is stored locally:

- Courses
- Assignments
- Notes
- In-app notifications

This allows the app to work without Firebase, cloud database services, user login, or internet connection.

---

### 2.14 Updated User Interface Theme

The app uses a customized dark theme with blue-green accent colors.

The current UI includes:

- Dark background
- Customized app bar
- Customized input fields
- Customized cards
- Bottom navigation styling
- Consistent primary and accent colors

---

## 3. Technology Stack

- Flutter
- Dart
- Android
- Hive
- Hive Flutter
- GoRouter
- Google Fonts
- Intl
- Image Picker
- Path Provider

---

## 4. Project Structure

The main project structure is:

```text
lib/
├── constants/
│   └── colors.dart
├── models/
│   ├── assignment_model.dart
│   ├── course_model.dart
│   ├── note_model.dart
│   └── notification_model.dart
├── pages/
│   ├── add_new_assignment.dart
│   ├── add_new_course.dart
│   ├── create_note.dart
│   ├── home_page.dart
│   ├── notifications_page.dart
│   ├── single_assignment_page.dart
│   ├── single_course_page.dart
│   ├── single_note_page.dart
│   └── main_screens/
│       ├── assignments_screen.dart
│       ├── courses_screen.dart
│       └── main_screen.dart
├── router/
│   └── router.dart
├── services/
│   └── database/
│       ├── assignment_service.dart
│       ├── course_service.dart
│       ├── note_service.dart
│       └── notifications_service.dart
├── widgets/
│   ├── countdown_timer.dart
│   ├── sample_button.dart
│   └── sample_input.dart
└── main.dart
```

---

## 5. How to Run the Project

### 5.1 Prerequisites

Before running the project, make sure the following tools are installed:

- Flutter SDK
- Android Studio
- Android SDK
- Android emulator or physical Android device
- Git

You can check your Flutter environment by running:

```bash
flutter doctor
```

If there are missing Android SDK or emulator requirements, follow the instructions shown by `flutter doctor`.

---

### 5.2 Recommended Android Test Environment

ClassPilot is designed for Android and has been tested using the following Android Studio emulator:

- Device: Pixel 7
- Android version: Android 16.0 Baklava
- API level: 36
- ABI: x86_64
- Device type: Virtual Android emulator

The app should also run on other recent Android emulators or physical Android devices that meet the Android project requirements. For grading and testing, using API 36 or another recent Android emulator is recommended.

Before running the app, make sure the emulator is started and visible to Flutter:

```bash
flutter devices
```

---

### 5.3 Clone the Repository

Clone the project from GitHub:

```bash
git clone https://github.com/ChengHe376/ClassPilot.git
```

Enter the project folder:

```bash
cd ClassPilot
```


---

### 5.4 Install Dependencies

Run:

```bash
flutter pub get
```

This will download all required Flutter packages.

---

### 5.5 Run the App

Start an Android emulator or connect a physical Android device.

Then run:

```bash
flutter run
```

If multiple devices are available, check devices with:

```bash
flutter devices
```

Then run the app on a selected device:

```bash
flutter run -d <device-id>
```

---

### 5.6 Build Debug APK

To build a debug APK, run:

```bash
flutter build apk --debug
```

The APK will be generated under:

```text
build/app/outputs/flutter-apk/app-debug.apk
```

---

## 6. Suggested Test Flow

After running the app, the following test flow can be used to verify the main features.

### 6.1 Test Course Management

1. Open the app.
2. Tap Add Course.
3. Enter course information.
4. Submit the course.
5. Confirm that the course appears on the home page and course page.
6. Open the course detail page.

Example test data:

```text
Course Name: Smart Phone Apps
Description: Flutter and Android mobile app development
Duration: 12 weeks
Schedule: Monday 10:00-12:00
Instructor: Dr. Chan
```

---

### 6.2 Test Assignment Management

1. Open a course detail page.
2. Tap Add Assignment.
3. Enter assignment information.
4. Select due date and due time.
5. Submit the assignment.
6. Confirm that the assignment appears under the correct course.
7. Confirm that the countdown timer is displayed.

Example test data:

```text
Assignment Name: Group Project Report
Description: Complete the final project document and README
Duration: 4 hours
Due Date: Select a future date
Due Time: 23:59
```

---

### 6.3 Test Upcoming Deadlines

1. Add several assignments with different future due dates.
2. Return to the home page.
3. Check the Upcoming Deadlines section.
4. Confirm that the nearest deadlines are displayed first.
5. Tap a deadline card and confirm that it opens the assignment detail page.

---

### 6.4 Test Assignment Search and Filtering

1. Open the Assignments page.
2. Enter a keyword in the search box.
3. Confirm that matching assignments are shown.
4. Clear the search box.
5. Change the filter to Upcoming.
6. Confirm that only future assignments are shown.
7. Change the filter to Overdue.
8. Confirm that only overdue assignments are shown.

---

### 6.5 Test Note Creation and Image Attachment

1. Open a course detail page.
2. Tap Add Notes.
3. Enter note information.
4. Tap Choose Image.
5. Select an image from the Android device or emulator gallery.
6. Confirm that the selected image preview is shown.
7. Submit the note.
8. Open the note detail page.
9. Confirm that the note image is displayed.

Example test data:

```text
Note Title: Lecture 1 Key Points
Description: This note records the main points from the first lecture.
Section Name: Introduction
Reference Books: Course slides
```

---

### 6.6 Test Deletion

Test assignment deletion:

1. Open an assignment detail page.
2. Tap the delete icon.
3. Confirm deletion.
4. Check that the assignment is removed.

Test note deletion:

1. Open a note detail page.
2. Tap the delete icon.
3. Confirm deletion.
4. Check that the note is removed.

Test course deletion:

1. Open a course detail page.
2. Tap Delete Course.
3. Confirm that the course and its related assignments and notes are removed.

---

## 7. Running the Image Feature on an Emulator

The note image feature selects images from the Android device gallery.

When using an Android emulator, the image should be available inside the emulator, not only on the Windows file system.

To prepare an image for testing:

1. Start the Android emulator.
2. Drag a `.jpg` or `.png` image from the computer into the emulator window.
3. Open the emulator Photos or Files app to confirm that the image exists.
4. Open ClassPilot.
5. Go to Add Note.
6. Tap Choose Image.
7. Select the image from the emulator gallery.

After selection, ClassPilot copies the image into the app's local document directory and saves the local image path with the note.

---

## 8. Troubleshooting

### 8.1 Flutter Dependencies

If dependencies are missing or outdated, run:

```bash
flutter clean
flutter pub get
flutter run
```

---

### 8.2 Android Build Cache Issues

If the Android build fails due to Gradle or Kotlin cache issues, try:

```bash
flutter clean
```

Then remove build folders:

```powershell
Remove-Item -Recurse -Force .\.dart_tool -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force .\build -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force .\android\.gradle -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force .\android\app\build -ErrorAction SilentlyContinue
```

Then run:

```bash
flutter pub get
flutter run
```

---

### 8.3 Kotlin Build Error with image_picker on Windows

On some Windows machines, if the Windows username contains non-ASCII characters, Kotlin may fail to compile the Android part of `image_picker`.

Example error:

```text
Execution failed for task ':image_picker_android:compileDebugKotlin'
source file or directory not found
```

This is an environment path issue caused by the Flutter Pub Cache path.

A possible fix is to set Flutter's `PUB_CACHE` to an English-only path.

PowerShell example:

```powershell
mkdir E:\FlutterPubCache
setx PUB_CACHE "E:\FlutterPubCache"
```

After setting this environment variable, close and reopen PowerShell or Android Studio.

Then run:

```bash
flutter clean
flutter pub get
flutter run
```

This configuration is only needed if the build environment has this path issue.

---

### 8.4 No Images Shown in Image Picker

If no image appears when testing on an emulator:

1. Drag an image file into the emulator.
2. Open the emulator Photos or Files app.
3. Confirm the image exists.
4. Restart the app and try Choose Image again.

The image picker reads images from the Android emulator or Android device gallery, not from the Flutter project folder.

---

## 9. Current Limitations

The current version focuses on local academic planning features.

Current limitations include:

- No user account login
- No cloud synchronization
- No Firebase backend
- No system-level Android push notifications
- One image per note
- No calendar view
- No multi-device sync

These limitations are intentional for the current local-first version and help keep the app lightweight, stable, and suitable for offline use.

---

## 10. Future Improvements

Possible future improvements include:

- System-level Android local notifications
- Calendar-style timetable view
- Multiple images per note
- Assignment editing
- Note editing
- Course editing
- Data export and backup
- Optional cloud synchronization
- Priority labels for assignments
- More detailed statistics dashboard

---

## 11. Summary

ClassPilot is a local-first academic planner for university students. It supports course management, assignment tracking, due date countdowns, upcoming deadline display, assignment search and filtering, study notes, local note image attachments, deletion functions, and in-app overdue reminders.

The app is implemented with Flutter and Hive, allowing it to run locally on Android without requiring a cloud backend or internet connection.
