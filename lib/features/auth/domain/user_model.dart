import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter_infrastructure_template/shared/enums/user_role.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

/// User model representing an authenticated user
///
/// This model uses freezed for immutability and code generation.
/// It includes basic user information and role for authorization.
@freezed
abstract class UserModel with _$UserModel {
  const UserModel._();

  const factory UserModel({
    required String id,
    required String email,
    required String name,
    @Default(UserRole.user) UserRole role,
    String? avatarUrl,
    DateTime? createdAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  /// Check if user has admin privileges
  bool get isAdmin => role.isAdmin;

  /// Check if user has manager or admin privileges
  bool get isManagerOrAbove => role.isManagerOrAbove;

  /// Get display name (defaults to email if name is empty)
  String get displayName => name.isEmpty ? email : name;

  /// Get initials from name
  String get initials {
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    } else if (parts.isNotEmpty && parts[0].isNotEmpty) {
      return parts[0][0].toUpperCase();
    }
    return email[0].toUpperCase();
  }
}
