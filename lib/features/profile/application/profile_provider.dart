import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_infrastructure_template/core/managers/auth_manager/auth_manager.dart';
import 'package:flutter_infrastructure_template/features/profile/domain/profile_model.dart';

/// Profile provider
final profileProvider = Provider<ProfileModel?>((ref) {
  final authState = ref.watch(authManagerProvider);
  final user = authState.value?.user;

  if (user == null) return null;

  return ProfileModel(
    name: user.name,
    email: user.email,
    bio: 'Software Developer',
    phone: '+1 234 567 8900',
    location: 'San Francisco, CA',
  );
});
