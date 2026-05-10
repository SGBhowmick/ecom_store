# ecom_store


App is a sleek, hobby-focused e-commerce application built with Flutter. It is designed for book enthusiasts to discover, review, and purchase their favorite titles with a community-driven shopping experience.

---

### 🚀 Key Features

* Personal Library: Users can create digital bookshelves to track books they own, want to read, or have finished.
* Smart Search & Filters: Filter by genre, author, ISBN, or community rating to find the perfect next read.
* Community Reviews: A dedicated section for users to write detailed reviews and engage in discussions about specific titles.
* Order Management: Simple and secure checkout process with real-time order tracking and history.
* Reading Recommendations: AI-driven suggestions based on reading habits and favorite genres.
* Wishlist Sync: Save books for later and receive notifications when they go on sale.

### 🛠 Tech Stack

* Framework: Flutter
* State Management: BLoC (Business Logic Component) for seamless UI updates and data flow.
* Backend: Firebase / REST API for product catalog and user authentication.
* Local Database: Hive or SQFlite for offline wishlist and reading progress.

### 📁 Project Architecture

The app follows a clean, modular structure to separate UI from business logic:

* Presentation Layer: Beautifully designed UI screens using custom widgets and BLoC for state handling.
* Domain Layer: Contains the core entities (Book, User, Order) and business logic use cases.
* Data Layer: Handles external data sources, API implementations, and local caching.
