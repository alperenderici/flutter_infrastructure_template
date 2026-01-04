import 'package:flutter_infrastructure_template/app.dart';
import 'package:flutter_infrastructure_template/bootstrap.dart';

/// Application entry point
///
/// This is the main function that starts the application.
/// It calls bootstrap which sets up error handling, initializes
/// services, and runs the app.
void main() {
  bootstrap(() => const App());
}
