import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/locale_provider.dart';
import '../models/models.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  String _filter = 'all';

  final List<RaceEvent> _events = [
    RaceEvent(
      id: '1',
      title: 'Amman Night Roll & Exotic Meet',
      eventType: 'car_meet',
      countryCode: 'JO',
      city: 'Amman',
      isOnline: false,
      entryFeeUsd: 15,
      prizePoolUsd: 1500,
    ),
    RaceEvent(
      id: '2',
      title: 'Global Exhaust Sound Showdown',
      eventType: 'online_showdown',
      countryCode: 'GLOBAL',
      city: 'Online Live',
      isOnline: true,
      entryFeeUsd: 5,
      prizePoolUsd: 3000,
    ),
    RaceEvent(
      id: '3',
      title: 'Yas Marina Track Day Qualifier',
      eventType: 'track_race',
      countryCode: 'AE',
      city: 'Abu Dhabi',
      isOnline: false,
      entryFeeUsd: 120,
      prizePoolUsd: 10000,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LocaleProvider>();
    final visible = _events.where((e) {
      if (_filter == 'online') return e.isOnline;
      if (_filter == 'local') return !e.isOnline;
      return true;
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              _chip(lp.t('الكل', 'All'), 'all'),
              const SizedBox(width: 8),
              _chip(lp.t('تجمعات وحلبات', 'In-Person'), 'local'),
              const SizedBox(width: 8),
              _chip(lp.t('منافسات أونلاين', 'Online'), 'online'),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: visible.length,
            itemBuilder: (_, i) {
              final e = visible[i];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Chip(
                            label: Text(e.isOnline ? lp.t('أونلاين دولي', 'Global Online') : '${e.city} (${e.countryCode})'),
                            backgroundColor: e.isOnline ? Colors.cyan.withOpacity(0.2) : Colors.deepOrange.withOpacity(0.2),
                          ),
                          Text(
                            '${lp.t('الجائزة:', 'Prize:')} ${lp.formatPrice(e.prizePoolUsd)}',
                            style: const TextStyle(color: Color(0xFF00E5FF), fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(e.title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('${lp.t('رسوم المشاركة:', 'Entry:')} ${lp.formatPrice(e.entryFeeUsd)}'),
                          ElevatedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(lp.t('تم تسجيل سيارتك في الفعالية!', 'Your car is registered!'))),
                              );
                            },
                            child: Text(lp.t('شارك الآن', 'Join Now')),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _chip(String label, String value) {
    final selected = _filter == value;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => setState(() => _filter = value),
    );
  }
}
