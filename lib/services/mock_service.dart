import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../models/ad.dart';
import '../models/user.dart';

/// Serviço responsável por simular operações com anúncios em memória.
class MockAdService {
  MockAdService()
      : _ads = List<Ad>.from(_seedAds),
        _user = const User(
          id: 'user-1',
          name: 'João Silva',
          phone: '+5511999999999',
          city: 'São Paulo - SP',
          avatarUrl: '',
          createdAt: DateTime(2024, 5, 5),
        );

  final List<Ad> _ads;
  final User _user;

  List<Ad> get ads => List.unmodifiable(_ads);

  User get currentUser => _user;

  Future<List<Ad>> fetchAdsNearby() async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    return List.unmodifiable(_ads);
  }

  Future<void> createAd(Ad ad) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final now = DateTime.now();
    _ads.add(ad.copyWith(createdAt: now, updatedAt: now));
  }

  Future<void> updateAd(Ad ad) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final index = _ads.indexWhere((element) => element.id == ad.id);
    if (index != -1) {
      _ads[index] = ad.copyWith(updatedAt: DateTime.now());
    }
  }

  Future<void> deleteAd(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    _ads.removeWhere((ad) => ad.id == id);
  }

  Ad generateAdId(Ad ad) {
    return ad.copyWith(id: 'ad-${Random().nextInt(999999)}');
  }

  static final List<Ad> _seedAds = <Ad>[
    Ad(
      id: 'ad-1',
      ownerId: 'user-2',
      title: 'Cesta de Frutas Orgânicas',
      description:
          'Cesta com frutas variadas (maçã, banana, etc.) próprias para consumo.',
      category: 'Frutas',
      expiresOn: DateTime.now().add(const Duration(days: 2)),
      quantity: '2 kg',
      photoUrl: 'https://images.unsplash.com/photo-1574226516831-e1dff420e12a',
      lat: -23.559616,
      lng: -46.658384,
      status: 'ativo',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      updatedAt: DateTime.now(),
      distanceKm: 1.2,
    ),
    Ad(
      id: 'ad-2',
      ownerId: 'user-3',
      title: 'Pães integrais frescos',
      description: 'Pães integrais assados hoje cedo. Leve quantos precisar.',
      category: 'Padaria',
      expiresOn: DateTime.now().add(const Duration(days: 1)),
      quantity: '6 unidades',
      photoUrl: 'https://images.unsplash.com/photo-1542838132-92c53300491e',
      lat: -23.564,
      lng: -46.658,
      status: 'ativo',
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
      updatedAt: DateTime.now(),
      distanceKm: 0.8,
    ),
  ];
}

/// Serviço simples que representa um mock da permissão de localização.
class MockLocationService {
  Future<bool> requestPermission() async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return true;
  }
}

/// Gerenciador global de estado do aplicativo.
class AppState extends ChangeNotifier {
  AppState(this._adService, this._locationService);

  final MockAdService _adService;
  final MockLocationService _locationService;

  bool _locationGranted = false;
  List<Ad> _ads = const [];
  bool _isLoadingAds = false;

  User get currentUser => _adService.currentUser;
  bool get locationGranted => _locationGranted;
  List<Ad> get ads => _ads;
  bool get isLoadingAds => _isLoadingAds;

  Future<void> requestLocation() async {
    _locationGranted = await _locationService.requestPermission();
    notifyListeners();
    if (_locationGranted) {
      await loadAds();
    }
  }

  Future<void> loadAds() async {
    _isLoadingAds = true;
    notifyListeners();
    _ads = await _adService.fetchAdsNearby();
    _isLoadingAds = false;
    notifyListeners();
  }

  Future<void> saveAd(Ad ad, {bool isEditing = false}) async {
    if (isEditing) {
      await _adService.updateAd(ad);
    } else {
      final newAd = _adService.generateAdId(ad);
      await _adService.createAd(newAd);
    }
    await loadAds();
  }

  Future<void> deleteAd(String id) async {
    await _adService.deleteAd(id);
    await loadAds();
  }

  List<Ad> adsByOwner(String ownerId) {
    return _ads.where((ad) => ad.ownerId == ownerId).toList();
  }

  List<Ad> searchAds(String term) {
    final lower = term.toLowerCase();
    return _ads
        .where((ad) =>
            ad.title.toLowerCase().contains(lower) ||
            ad.category.toLowerCase().contains(lower))
        .toList();
  }

  void reset() {
    _locationGranted = false;
    _ads = const [];
    _isLoadingAds = false;
    notifyListeners();
  }
}
