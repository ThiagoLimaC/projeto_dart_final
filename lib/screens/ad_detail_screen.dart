import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/ad.dart';
import '../services/mock_service.dart';
import '../widgets/status_chip.dart';

class AdDetailScreen extends StatelessWidget {
  const AdDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ad = ModalRoute.of(context)?.settings.arguments as Ad?;
    final owner = context.read<AppState>().currentUser;
    final contactNumber = ad?.ownerId == owner.id ? owner.phone : '+5511988880000';

    if (ad == null) {
      return const Scaffold(
        body: Center(child: Text('Anúncio não encontrado.')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(ad.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              ad.photoUrl,
              height: 220,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 220,
                color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                child: Icon(
                  Icons.food_bank,
                  size: 96,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  ad.title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              StatusChip(status: ad.status),
            ],
          ),
          const SizedBox(height: 8),
          Text(ad.description),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: [
              _InfoTile(icon: Icons.category, label: 'Categoria', value: ad.category),
              _InfoTile(
                icon: Icons.timer_outlined,
                label: 'Validade',
                value: '${ad.expiresOn.day}/${ad.expiresOn.month}/${ad.expiresOn.year}',
              ),
              _InfoTile(icon: Icons.scale, label: 'Quantidade', value: ad.quantity),
              if (ad.distanceKm != null)
                _InfoTile(
                  icon: Icons.map,
                  label: 'Distância',
                  value: '${ad.distanceKm!.toStringAsFixed(1)} km',
                ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Localização (mock)',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                _MockMapPlaceholder(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: () => _openWhatsApp(contactNumber),
              icon: const Icon(Icons.whatsapp),
              label: const Text('Entrar em contato'),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openWhatsApp(String phone) async {
    final uri = Uri.parse('https://wa.me/$phone');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(value),
        ],
      ),
    );
  }
}

class _MockMapPlaceholder extends StatelessWidget {
  const _MockMapPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Icon(
          Icons.map,
          size: 72,
          color: Color(0xFF4CAF50),
        ),
      ),
    );
  }
}
