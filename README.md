# Prime Sieve Task

Flutter demo task that includes authentication, background computation (Prime Sieve Algorithm), and push notifications.

------------------------------------------------------------------------------------

# Features

- Animated splash screen with navigation logic
- Login & mock authentication with validation
- Secure token storage and logout handling
- Prime number calculation using the Sieve of Eratosthenes algorithm
- Background isolate for heavy computation (non-blocking UI)
- Local notification when computation completes
- Clean, feature-based architecture
- Ready for unit and widget testing
- Works on iOS and Android

------------------------------------------------------------------------------------

# Project Architecture

This project follows a feature-based Clean Architecture pattern using BLoC for state management.  
Each feature is self-contained, ensuring clear boundaries and easy scalability.

------------------------------------------------------------------------------------

# Architecture

- Feature-based structure — easy to extend or refactor
- Clean Architecture — clear separation between UI, business logic, and data layers
- BLoC pattern — predictable, testable, and reactive
- Manual dependency injection — all dependencies are explicit
- Null Safety — enforced throughout the project

------------------------------------------------------------------------------------

# Authentication Flow

1. Splash Screen
   - Beautiful gradient background with animated blur effect
   - Delays for 3 seconds to simulate loading
   - Reads stored token from flutter_secure_storage
   - Navigates to:
     - HomePage if authenticated
     - LoginPage otherwise

2. Login Screen
   - Validates username and password before submission
   - Mock credentials for demonstration
   - On success:
     - Stores a mock token securely
     - Redirects to HomePage
   - On failure:
     - Displays error message

3. Logout
   - Clears secure storage
   - Redirects to LoginPage

------------------------------------------------------------------------------------

# Prime Number Generation

This app uses the Sieve of Eratosthenes, one of the most efficient algorithms for finding all prime numbers up to a given limit.

# Know How
1. Create a list marking all numbers as “prime.”
2. Starting from 2, mark all multiples as non-prime.
3. Repeat for each next unmarked number up to root(n).
4. The remaining unmarked numbers are primes.

# Implementation Notes
- Runs inside a background isolate, so the UI stays smooth
- Displays:
  - Number of primes found
  - Execution time in milliseconds
  - Sends a local notification when the sieve completes

------------------------------------------------------------------------------------

# Design

- Unified color palette from AppColors for consistent styling
- Elegant gradient backgrounds
- Splash Screen: blur + animated transitions
- Login Screen:
  - Password visibility toggle
  - Animated “demo credentials” reveal on icon click
- Home Screen:
  - Card-based layout for input
  - Grid view for results with fade-in animation

------------------------------------------------------------------------------------

# Decisions


- flutter_bloc : Predictable, structured state management 
- Manual dependency injection : Keeps logic explicit and easy to trace 
- Feature-based folders : Scales cleanly with new modules 
- Background isolates : Keep UI smooth/non-blocking during prime computation 
- Clean Architecture : Separation of concerns between layers 
- Centralized AppColors : Consistent UI and easy theming 

------------------------------------------------------------------------------------

# Tech

- Flutter 3.x
- Dart
- flutter_bloc
- flutter_secure_storage
- flutter_local_notifications
