import 'package:flutter/material.dart';

/// Modelo que representa um anúncio de alimento disponível para troca ou doação.
@immutable
class Ad {
  const Ad({
    required this.id,
    required this.ownerId,
    required this.title,
    required this.description,
    required this.category,
    required this.expiresOn,
    required this.quantity,
    required this.photoUrl,
    required this.lat,
    required this.lng,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.distanceKm,
  });

  final String id;
  final String ownerId;
  final String title;
  final String description;
  final String category;
  final DateTime expiresOn;
  final String quantity;
  final String photoUrl;
  final double lat;
  final double lng;
  final String status; // ativo, entregue, arquivado
  final DateTime createdAt;
  final DateTime updatedAt;
  final double? distanceKm;

  Ad copyWith({
    String? id,
    String? ownerId,
    String? title,
    String? description,
    String? category,
    DateTime? expiresOn,
    String? quantity,
    String? photoUrl,
    double? lat,
    double? lng,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    double? distanceKm,
  }) {
    return Ad(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      expiresOn: expiresOn ?? this.expiresOn,
      quantity: quantity ?? this.quantity,
      photoUrl: photoUrl ?? this.photoUrl,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      distanceKm: distanceKm ?? this.distanceKm,
    );
  }
}
