import 'package:flutter/material.dart';

/// Modelo que representa um usuário do Bora Trocar!.
@immutable
class User {
  const User({
    required this.id,
    required this.name,
    required this.phone,
    required this.city,
    required this.avatarUrl,
    required this.createdAt,
  });

  final String id;
  final String name;
  final String phone;
  final String city;
  final String avatarUrl;
  final DateTime createdAt;
}
