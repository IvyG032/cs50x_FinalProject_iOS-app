# SPLITZ
#### Video Demo:  <[URL HERE](https://youtu.be/hIsuvrcS6Gk)>
#### Description:

Splitz is a native iOS application designed to help users track deadlines and manage tasks efficiently. Built with SwiftUI and SwiftData, this app provides a clean, intuitive interface for task management with full CRUD (Create, Read, Update, Delete) functionality.

## Inspiration

The concept for Splitz emerged from my daily work experience, where tracking multiple project deadlines is crucial. Initially inspired by the programming concept of recursion and base cases, I envisioned an app that would allow users to break down large tasks into smaller, manageable pieces. While the final implementation focused on core task management features, the underlying philosophy remains: helping users find clear starting points for overwhelming projects.

## Features

### Core Functionality
- **Add New Tasks**: Create tasks with custom names and due dates
- **View Task List**: Display all tasks in a clean, organized interface
- **Edit Tasks**: Modify existing task details including names and deadlines
- **Delete Tasks**: Remove completed or unwanted tasks with swipe gestures
- **Data Persistence**: All tasks are automatically saved using SwiftData

### User Interface
- **Intuitive Design**: Clean iOS interface following Apple's design guidelines
- **Random SF Symbols**: Each task is decorated with randomly assigned SF symbols for visual appeal
- **Date Selection**: Graphical date picker for easy deadline setting
- **Empty State**: Helpful guidance when no tasks exist
- **Navigation**: Smooth transitions between add/edit views using SwiftUI's modal presentations

### Technical Implementation
- **SwiftUI**: UI framework for responsive, native iOS experience
- **SwiftData**: Apple's latest data persistence framework for seamless data management
- **CRUD Operations**: Complete Create, Read, Update, Delete functionality
- **Data Validation**: Input validation to ensure data integrity
- **Responsive Design**: Optimized for various iOS device sizes

## Project Structure
```plaintext
Splitz/
├── splitz_1App.swift              # Main app entry point with SwiftData configuration
├── ContentView.swift              # Root view with TabView navigation
│
├── Views/
│   ├── HomeView.swift             # Main task list display with CRUD operations
│   ├── AddTaskView.swift          # Task creation form with input validation
│   ├── EditTaskView.swift         # Task editing interface with data binding
│   └── SettingView.swift          # App settings and preferences
│
├── Models/
│   └── TaskData.swift             # SwiftData model defining task structure
│
└── Utils/
    └── randomIcon.swift           # Random SF Symbol generation utilities
```

## Technical Challenges Overcome

During development, I encountered and solved several technical challenges:

1. **Data Persistence Setup**: Successfully implemented SwiftData for local data storage, replacing initial static data arrays
2. **UI State Management**: Managed complex state between multiple views using @State, @Environment, and @Bindable property wrappers
3. **Navigation Flow**: Implemented seamless navigation between task list, add task, and edit task views
4. **User Interaction**: Added tap gestures and swipe-to-delete functionality while maintaining iOS design standards
5. **Data Binding**: Established proper two-way data binding between UI components and data models

## Key Learning Outcomes

Through building Splitz, I gained proficiency in:
- iOS app development lifecycle
- SwiftUI declarative programming paradigm
- SwiftData for modern iOS data persistence
- Apple's Human Interface Guidelines
- Mobile app architecture and design patterns
- Debugging and problem-solving in Xcode environment

## Reflection

Building Splitz has been an incredible learning experience that bridged my background in design with software development. The project demonstrates not only technical competency in iOS development but also the ability to rapidly acquire new skills and apply them to create functional, user-friendly applications.

This app represents more than just code—it's a testament to the power of structured learning, persistent effort, and the practical application of computer science fundamentals in creating solutions for real-world problems.

---

*Developed as a final project for CS50's Introduction to Computer Science*
