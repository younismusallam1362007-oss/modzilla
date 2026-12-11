import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/locale_provider.dart';

class GarageScreen extends StatelessWidget {
  const GarageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LocaleProvider>();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(lp.t('محفظة الدعم المباشر', 'Creator Gift Wallet'), style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 6),
                Text(lp.formatPrice(315.38), style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF00E5FF))),
                const SizedBox(height: 4),
                Text(lp.t('صافي أرباحك (75% من الدعم بعد عمولة المنصة)', 'Net earnings (75% share after 25% platform fee)'), style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(lp.t('سياراتي الفريدة', 'My Unique Garage'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: ListTile(
            leading: const Icon(Icons.directions_car, size: 36, color: Color(0xFFFF5722)),
            title: const Text('2023 Nissan GT-R Nismo', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(lp.t('تعديل: توربو مزدوج + كاربون فايبر • 720 حصان', 'Mods: Twin-Turbo + Carbon Kit • 720 HP')),
            trailing: const Icon(Icons.verified, color: Color(0xFF00E5FF)),
          ),
        ),
      ],
    );
  }
}
