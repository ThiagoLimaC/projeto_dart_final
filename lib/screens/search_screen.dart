import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/ad.dart';
import '../routes.dart';
import '../services/mock_service.dart';
import '../widgets/ad_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Ad> _results = const [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ads = context.read<AppState>().ads;
      setState(() => _results = ads);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buscar')), 
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Buscar por alimento ou categoria',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onChanged: (value) {
                final results = context.read<AppState>().searchAds(value);
                setState(() => _results = results);
              },
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                Container(
                  height: 180,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Stack(
                    children: const [
                      Center(
                        child: Icon(
                          Icons.location_on,
                          size: 48,
                          color: Color(0xFF4CAF50),
                        ),
                      ),
                      Positioned(
                        top: 24,
                        left: 32,
                        child: Icon(Icons.location_on, color: Colors.redAccent),
                      ),
                      Positioned(
                        bottom: 24,
                        right: 32,
                        child: Icon(Icons.location_on, color: Colors.orangeAccent),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                ..._results.map(
                  (ad) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: AdCard(
                      ad: ad,
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.adDetail,
                        arguments: ad,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
