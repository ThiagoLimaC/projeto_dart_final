import 'package:flutter/material.dart';

import '../models/ad.dart';

class AdCard extends StatelessWidget {
  const AdCard({
    super.key,
    required this.ad,
    this.onTap,
  });

  final Ad ad;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final expiresIn = ad.expiresOn.difference(DateTime.now()).inDays;

    return Card(
      elevation: 1,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.network(
                ad.photoUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: theme.colorScheme.primary.withOpacity(0.1),
                  child: Icon(
                    Icons.food_bank,
                    size: 72,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ad.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    ad.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      Chip(
                        avatar: const Icon(Icons.category, size: 16),
                        label: Text(ad.category),
                      ),
                      Chip(
                        avatar: const Icon(Icons.timer, size: 16),
                        label: Text(
                          expiresIn > 0
                              ? 'Vence em $expiresIn dias'
                              : 'Vence hoje',
                        ),
                      ),
                      if (ad.distanceKm != null)
                        Chip(
                          avatar: const Icon(Icons.place, size: 16),
                          label: Text('${ad.distanceKm!.toStringAsFixed(1)} km'),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
