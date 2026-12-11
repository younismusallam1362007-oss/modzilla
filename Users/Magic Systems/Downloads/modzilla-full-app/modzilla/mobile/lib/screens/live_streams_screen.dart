import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/locale_provider.dart';
import '../models/models.dart';

class LiveStreamsScreen extends StatefulWidget {
  const LiveStreamsScreen({super.key});

  @override
  State<LiveStreamsScreen> createState() => _LiveStreamsScreenState();
}

class _LiveStreamsScreenState extends State<LiveStreamsScreen> {
  static const double _platformCommission = 0.25; // 25% reasonable platform share

  final List<LiveStreamRoom> _rooms = [
    LiveStreamRoom(
      id: 'stream-1',
      hostName: 'Tariq_GT3',
      carName: 'Porsche 911 GT3 RS Carbon',
      title: 'Live Dyno Run & Exhaust Show!',
      viewerCount: 1420,
      totalGiftsUsd: 420.50,
    ),
    LiveStreamRoom(
      id: 'stream-2',
      hostName: 'Kareem_GTR',
      carName: 'Nissan Skyline R34 Midnight',
      title: 'Drift Arena Practice Session',
      viewerCount: 890,
      totalGiftsUsd: 185.00,
    ),
  ];

  final List<GiftOption> _gifts = const [
    GiftOption(id: 'turbo_boost', nameAr: 'توربو بوست', nameEn: 'Turbo Boost', coins: 50, usdValue: 0.99),
    GiftOption(id: 'nitro_flame', nameAr: 'لهب النيترو', nameEn: 'Nitro Flame', coins: 250, usdValue: 4.99),
    GiftOption(id: 'gold_rims', nameAr: 'جنوط ذهبية', nameEn: 'Gold Rims', coins: 1000, usdValue: 19.99),
    GiftOption(id: 'supercar_trophy', nameAr: 'كأس مودزيلا', nameEn: 'Modzilla Trophy', coins: 5000, usdValue: 99.99),
  ];

  void _openGiftSheet(LiveStreamRoom room, LocaleProvider lp) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF171A23),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              lp.t('ادعم ${room.hostName} بهدية مباشرة', 'Support ${room.hostName} with a Gift'),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              lp.t('عمولة المنصة 25% — يصل 75% مباشرة لصاحب السيارة', '25% platform fee — 75% goes directly to the creator'),
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 14),
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              childAspectRatio: 2.3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              children: _gifts.map((g) {
                return OutlinedButton(
                  onPressed: () {
                    setState(() => room.totalGiftsUsd += g.usdValue);
                    Navigator.pop(context);
                    final fee = (g.usdValue * _platformCommission).toStringAsFixed(2);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          lp.t(
                            'تم إرسال ${g.nameAr}! (عمولة المنصة: \$$fee)',
                            'Sent ${g.nameEn}! (Platform fee: \$$fee)',
                          ),
                        ),
                      ),
                    );
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(lp.isArabic ? g.nameAr : g.nameEn, style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(lp.formatPrice(g.usdValue), style: const TextStyle(fontSize: 12, color: Color(0xFF00E5FF))),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LocaleProvider>();

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: _rooms.length,
      itemBuilder: (_, i) {
        final room = _rooms[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(6)),
                      child: const Text('LIVE', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                    ),
                    const SizedBox(width: 8),
                    Text('${room.viewerCount} ${lp.t('مشاهد', 'viewers')}'),
                    const Spacer(),
                    Text(lp.formatPrice(room.totalGiftsUsd), style: const TextStyle(color: Color(0xFF00E5FF), fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 10),
                Text(room.title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                Text('${room.hostName} • ${room.carName}', style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.card_giftcard),
                        label: Text(lp.t('إرسال دعم مادي', 'Send Gift')),
                        onPressed: () => _openGiftSheet(room, lp),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
