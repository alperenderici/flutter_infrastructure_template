import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Selected tab index provider
///
/// Tracks the currently selected tab in the main navigation.
final selectedTabProvider = StateProvider<int>((ref) => 0);
