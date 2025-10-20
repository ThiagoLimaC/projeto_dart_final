import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/ad.dart';
import '../routes.dart';
import '../services/mock_service.dart';
import '../widgets/status_chip.dart';

class MyAdsScreen extends StatelessWidget {
  const MyAdsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final user = appState.currentUser;
    final myAds = appState.adsByOwner(user.id);

    return Scaffold(
      appBar: AppBar(title: const Text('Meus Anúncios')),
      body: myAds.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Text(
                  'Você ainda não publicou anúncios. Toque em "Anunciar" na tela inicial para começar.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: myAds.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final ad = myAds[index];
                return _AdTile(ad: ad);
              },
            ),
    );
  }
}

class _AdTile extends StatelessWidget {
  const _AdTile({required this.ad});

  final Ad ad;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    ad.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
                StatusChip(status: ad.status),
              ],
            ),
            const SizedBox(height: 8),
            Text(ad.description),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              children: [
                _InfoRow(icon: Icons.category, label: ad.category),
                _InfoRow(icon: Icons.timer, label: 'Vence em ${ad.expiresOn.difference(DateTime.now()).inDays} dias'),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.createAd,
                        arguments: ad,
                      );
                    },
                    icon: const Icon(Icons.edit),
                    label: const Text('Editar'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                    ),
                    onPressed: () => _confirmDeletion(context, ad.id),
                    icon: const Icon(Icons.delete),
                    label: const Text('Excluir'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDeletion(BuildContext context, String adId) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir anúncio'),
        content: const Text('Tem certeza que deseja excluir este anúncio?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await context.read<AppState>().deleteAd(adId);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Anúncio removido.')),
      );
    }
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18),
        const SizedBox(width: 4),
        Text(label),
      ],
    );
  }
}
