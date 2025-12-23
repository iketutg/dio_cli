# dio_cli

A new Flutter project.

## Getting Started


dart run ./lib/main.dart

# Step Step Clean Architecture 

## buat structure folder 

lib/
 ├──main.dart
 ├── core/
 │   └── dio_client.dart
 ├── domain/
 │   ├── entities/
 │   │   └── prediction_entity.dart
 │   └── usecases/
 │       └── prediction_usecase.dart
 └── data/
     ├── models/
     │   └── prediction_model.dart
     └── services/
         └── prediction_api_service.dart

