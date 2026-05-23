# Flutter Project Development Rules

This document outlines the development rules and architectural patterns used in this Flutter project. Follow these guidelines when starting new Flutter projects to maintain consistency and best practices.

## Architecture Style

### Clean Architecture with Feature-Based Structure
- **Clean Architecture**: Separation of concerns with distinct layers (core, features)
- **Feature-First Approach**: Each feature is self-contained with its own controllers, models, views, and bindings
- **Dependency Injection**: Uses GetX for dependency management and service location
- **Service Layer**: Centralized services for API calls, state management, and utilities

### Core Architecture Components
```
lib/
├── core/                    # Shared utilities and services
│   ├── config/             # App configuration and roles
│   ├── routes/             # Navigation and routing
│   ├── services/           # Business logic services
│   ├── style/              # Theming and styling
│   ├── utils/              # Utility functions
│   └── widgets/            # Reusable UI components
├── features/               # Feature modules
│   ├── auth/              # Authentication features
│   ├── products/          # Product-related features
│   └── app/               # Main app features
└── firebase_options.dart   # Firebase configuration
```

## Folder Structure Philosophy

### Core Directory Organization
- **config/**: App configuration, roles, and builders
- **routes/**: Navigation logic, middleware, and page definitions
- **services/**: Business logic (API, state management, Firebase, pagination)
- **style/**: Theme definitions and style repositories
- **utils/**: Helper functions and validators
- **widgets/**: Reusable UI components

### Feature Directory Structure
Each feature follows this pattern:
```
feature_name/
├── controller.dart         # Business logic and state management
├── index.dart             # Main view widget
├── binding.dart           # Dependency injection setup
├── models/                # Data models and navigation models
└── widgets/               # Feature-specific widgets
```

## State Management Usage

### GetX Implementation
- **Controllers**: Extend `GetxController` for business logic
- **Dependency Injection**: Use `Get.put()` and `Get.find()`
- **Navigation**: `Get.toNamed()`, `Get.offAllNamed()`
- **Dialogs**: `Get.dialog()`, `Get.snackbar()`

### Custom Observable Pattern
- Use custom `Obs<T>` class for state management with three states:
  - `VariableStatus.loading`: Initial or loading state
  - `VariableStatus.hasData`: Success state with data
  - `VariableStatus.hasError`: Error state with message

### State Management Rules
```dart
class ExampleController extends GetxController {
  Obs<Product> product = Obs(null);
  
  Future<void> fetchData() async {
    ResponseModel response = await APIService.instance.request(
      Request(endPoint: EndPoints.products),
    );
    if (response.success) {
      product.data = response.data;  // Automatically sets status to hasData
    } else {
      product.error = response.message;  // Automatically sets status to hasError
    }
  }
}
```

## Naming Conventions

### File Naming
- **kebab-case** for directories: `product_details/`
- **snake_case** for files: `product_details.dart`, `api_service.dart`
- **index.dart** for main entry points in each feature

### Class Naming
- **PascalCase** for classes: `ProductDetailsPageController`, `APIService`
- **camelCase** for variables and methods: `fetchData()`, `productDetails`
- **UPPER_SNAKE_CASE** for constants: `kStorageApp`, `baseUrl`

### Widget Naming
- Use descriptive names: `MainCarouselSlider`, `AppElevatedButton`
- Prefix app-specific widgets: `App`, `Main`, `Custom`

## Controller Responsibilities

### Controller Structure
```dart
class FeatureController extends GetxController {
  // Dependencies
  final Service service;
  
  // State variables
  Obs<Data> data = Obs(null);
  final formKey = GlobalKey<FormState>();
  late TextEditingController controller;
  
  // Lifecycle
  @override
  void onInit() {
    // Initialize controllers and fetch initial data
    super.onInit();
  }
  
  // Business logic methods
  Future<void> performAction() async {
    // Handle business logic
  }
}
```

### Controller Rules
- **Single Responsibility**: Each controller handles one feature's logic
- **Dependency Injection**: Inject dependencies via constructor or Get.find()
- **State Management**: Use `Obs<T>` for reactive state
- **Form Handling**: Use `GlobalKey<FormState>` for form validation
- **Error Handling**: Centralized error handling with user feedback

## Repository Pattern Usage

### API Service Layer
- **Centralized API Service**: Single `APIService` class using singleton pattern
- **Request/Response Models**: Standardized request and response handling
- **Error Handling**: Centralized error handling with custom error types

### Repository Implementation
```dart
// Request Model
class Request<T> {
  RequestMethod method;
  String endPoint;
  Map<String, dynamic>? body;
  T Function(Map<String, dynamic> json)? fromJson;
}

// Response Model
class ResponseModel {
  bool success;
  String message;
  var data;
  APIError? errorType;
}

// API Service Usage
ResponseModel response = await APIService.instance.request(
  Request(
    endPoint: EndPoints.products,
    method: RequestMethod.get,
    fromJson: Product.fromJson,
  ),
);
```

## Model Design Approach

### Model Structure
```dart
class Product {
  // Required fields
  final int id;
  final String name;
  final num totalPrice;
  
  // Optional fields
  final String? description;
  final num? priceBeforeDiscount;
  
  // Constructor
  Product({
    required this.id,
    required this.name,
    this.description,
    required this.totalPrice,
  });
  
  // JSON serialization
  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["id"],
    name: json["name"],
    description: json["description"],
    totalPrice: json["total_price"],
  );
  
  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "description": description,
    "total_price": totalPrice,
  };
  
  // Copy method for immutability
  Product copyWith({
    int? id,
    String? name,
    String? description,
    num? totalPrice,
  }) => Product(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
    totalPrice: totalPrice ?? this.totalPrice,
  );
}
```

### Model Rules
- **Immutable by Default**: Use `final` fields
- **Required Fields**: Mark required fields in constructor
- **JSON Serialization**: Implement `fromJson` and `toJson` methods
- **Copy Method**: Provide `copyWith` for creating updated instances
- **Inheritance**: Use inheritance for related models (e.g., `ProductDetails extends Product`)

## Firebase Integration Pattern

### Firebase Configuration
- **Centralized Setup**: Initialize Firebase in `AppBuilder` service
- **Options Management**: Use `firebase_options.dart` for platform-specific configs
- **Service Integration**: Wrap Firebase services in custom service classes

### Firebase Messaging Service
```dart
class FirebaseMessagingService {
  static late FirebaseMessaging firebase;
  
  static Future<void> init() async {
    firebase = FirebaseMessaging.instance;
    await firebase.requestPermission();
    await getToken();
  }
  
  static Future<String?>? getToken() async {
    final token = await firebase.getToken();
    log("Firebase messaging token: $token");
    return token;
  }
}
```

### Firebase Rules
- **Service Wrapper**: Wrap Firebase services in custom classes
- **Initialization**: Initialize Firebase in app startup sequence
- **Token Management**: Handle FCM tokens for push notifications
- **Error Handling**: Log Firebase errors appropriately

## Error Handling Strategy

### Centralized Error Handling
- **API Error Types**: Define custom error types in `APIError` enum
- **Response Model**: Standardized response with success/error states
- **User Feedback**: Use `Get.snackbar()` for user notifications
- **Logging**: Use `dart:developer` for debugging logs

### Error Handling Pattern
```dart
try {
  Response response = await _dio.request(fullEndPoint);
  responseModel = await responseModelling<T>(response, fromJson: request.fromJson);
} on DioException catch (error) {
  responseModel = mainErrorHandler(error);
} catch (e) {
  responseModel = ResponseModel(
    success: false,
    data: e,
    message: 'some error',
  )..statusCode = 0;
}
```

### Error Handling Rules
- **Try-Catch Blocks**: Wrap all API calls in try-catch blocks
- **Specific Exceptions**: Handle specific exceptions (DioException, ModellingException)
- **User Messages**: Provide user-friendly error messages
- **Logging**: Log errors for debugging purposes

## UI Composition Rules

### Widget Composition
- **Stateless Widgets**: Prefer stateless widgets for views
- **Controller Integration**: Use `Get.put()` for controller instantiation
- **Form Handling**: Use `Form` widget with `GlobalKey` for validation
- **Loading States**: Use `Loading.show()` and `Loading.close()` for loading indicators

### View Structure
```dart
class FeaturePage extends StatelessWidget {
  const FeaturePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FeatureController());
    return Scaffold(
      body: Form(
        key: controller.formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 16),
          children: [
            // Form fields and UI elements
          ],
        ),
      ),
    );
  }
}
```

### UI Rules
- **Responsive Design**: Use `ListView` and proper padding
- **Custom Widgets**: Create reusable widgets in `core/widgets/`
- **Loading Indicators**: Use consistent loading patterns
- **Form Validation**: Implement proper form validation with feedback

## Code Separation Principles

### Separation of Concerns
- **Business Logic**: Keep in controllers
- **UI Logic**: Keep in views
- **Data Models**: Keep in separate model files
- **Services**: Keep in service layer
- **Utilities**: Keep in utils directory

### Import Organization
```dart
// Dart imports
import 'dart:developer';

// Package imports
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Core imports
import '../../../core/services/rest_api/rest_api.dart';
import '../../../core/widgets/loading/loading.dart';

// Feature imports
import '../models/product.dart';
```

### Separation Rules
- **Feature Isolation**: Each feature is self-contained
- **Core Services**: Shared functionality in core directory
- **No Circular Dependencies**: Maintain clear dependency hierarchy
- **Export Files**: Use barrel exports for cleaner imports

## Additional Development Rules

### Dependencies
- **GetX**: For state management, dependency injection, and navigation
- **Dio**: For HTTP requests with interceptors and error handling
- **Easy Localization**: For internationalization support
- **Firebase Core & Messaging**: For backend services
- **Get Storage**: For local data persistence
- **Cached Network Image**: For efficient image loading

### Code Quality
- **Null Safety**: Use null-safe Dart syntax
- **Type Safety**: Prefer explicit types over `var`
- **Documentation**: Add comments for complex logic
- **TODO Comments**: Mark incomplete features with TODO comments

### Performance
- **Lazy Loading**: Implement lazy loading for large datasets
- **Image Caching**: Use `cached_network_image` for efficient image handling
- **Pagination**: Use custom pagination controller for large lists
- **Memory Management**: Dispose controllers and resources properly

This architecture provides a solid foundation for scalable Flutter applications with clear separation of concerns, maintainable code, and consistent patterns throughout the project.
