import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/ad.dart';
import '../routes.dart';
import '../services/mock_service.dart';
import '../widgets/ad_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final appState = context.read<AppState>();
      if (appState.ads.isEmpty) {
        appState.loadAds();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final ads = appState.ads;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bora Trocar!'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.search),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => context.read<AppState>().loadAds(),
        child: appState.isLoadingAds
            ? const Center(child: CircularProgressIndicator())
            : ads.isEmpty
                ? const Center(
                    child: Text(
                      'Nenhum anúncio por aqui ainda. Que tal publicar o primeiro?'
                      ' Toque em "Anunciar" para começar.',
                      textAlign: TextAlign.center,
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: ads.length,
                    itemBuilder: (context, index) {
                      final ad = ads[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: AdCard(
                          ad: ad,
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.adDetail,
                            arguments: ad,
                          ),
                        ),
                      );
                    },
                  ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, AppRoutes.createAd),
        icon: const Icon(Icons.add),
        label: const Text('Anunciar'),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        onTap: (index) => _onTabSelected(context, index, ads: ads),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Buscar'),
          BottomNavigationBarItem(icon: Icon(Icons.add_box), label: 'Anunciar'),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'Meus'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }

  void _onTabSelected(BuildContext context, int index, {required List<Ad> ads}) {
    switch (index) {
      case 1:
        Navigator.pushNamed(context, AppRoutes.search, arguments: ads);
        break;
      case 2:
        Navigator.pushNamed(context, AppRoutes.createAd);
        break;
      case 3:
        Navigator.pushNamed(context, AppRoutes.myAds);
        break;
      case 4:
        Navigator.pushNamed(context, AppRoutes.profile);
        break;
      default:
        break;
    }
  }
}
