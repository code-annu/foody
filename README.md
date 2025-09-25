# foody

Foodie‑Delivery Workflow Demo (Flutter + BLoC)

A Flutter demo app implementing a simple food‑ordering workflow using BLoC architecture, built to
showcase clean architecture, proper state management, error handling, and test coverage.

#Table of Contents

1. Overview
2. Architecture & Design
3. Features & Workflow
4. How to Run
5. Screenshots

-> Overview

1. This demo app provides a minimal but realistic food ordering flow:
2. Display a list of nearby restaurants
3. View restaurant details & menu

It focuses only on the workflow (no login, no user accounts) and emphasizes clean architecture,
BLoC
usage, design, and testability.

Architecture & Design

Uses BLoC (using the flutter_bloc package) to manage state transitions and business logic, keeping
UI layer thin

Follows SOLID principles:

Single Responsibility: each class has one reason to change

Open/Closed: extension via abstractions/interfaces, not modifying existing code

Dependency Inversion: UI depends on abstractions (repositories, use cases)

Layered architecture:

Presentation: UI widgets & pages, BLoC classes

Domain: entities, use cases / business logic

Data: repository implementations, data sources (fake / in‑memory / API stubs)

Error handling: network or data errors are surfaced in BLoCs, UI shows error messages and retry
buttons

Aesthetic UI: use of clean, modern Material design, consistent theming, spacing, typography, and
simple animations/transitions

Features & Workflow

Restaurants List: Fetch and display nearby restaurants (dummy/fake API)

Restaurant Detail & Menu: Show menu items, restaurant info

At each step, loading states, error states, empty states are handled gracefully.

#Clone the repository:
-> git clone https://github.com/your-username/foodie_workflow_flutter.git
-> cd foodie_workflow_flutter

#Fetch dependencies:
-> flutter pub get

#Run on an emulator or connected device:
-> flutter run