import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/locale_provider.dart';
import '../models/models.dart';

class AiStoreScreen extends StatefulWidget {
  const AiStoreScreen({super.key});

  @override
  State<AiStoreScreen> createState() => _AiStoreScreenState();
}

class _AiStoreScreenState extends State<AiStoreScreen> {
  final List<StoreProduct> _products = [
    StoreProduct(
      id: 'p1',
      sourcePlatform: 'Alibaba',
      titleAr: 'جناح خلفي كاربون فايبر GT',
      titleEn: 'Forged Carbon Fiber GT Wing',
      category: 'body_kit',
      compatibleMakes: ['Porsche', 'BMW', 'Nissan'],
      costPriceUsd: 240,
      profitMargin: 0.20,
      aiMatchNotes: 'AI Fitment Verified • 4.9★ Supplier',
    ),
    StoreProduct(
      id: 'p2',
      sourcePlatform: 'AliExpress',
      titleAr: 'إضاءة سقف نجوم ذكية 64 لون',
      titleEn: 'Starlight LED Headliner Kit',
      category: 'interior',
      compatibleMakes: ['Universal'],
      costPriceUsd: 65,
      profitMargin: 0.20,
      aiMatchNotes: 'Universal 12V • Fast Shipping',
    ),
    StoreProduct(
      id: 'p3',
      sourcePlatform: 'Amazon',
      titleAr: 'فلتر هواء رياضي عالي التدفق',
      titleEn: 'High-Flow Cold Air Intake Filter',
      category: 'performance',
      compatibleMakes: ['BMW', 'Toyota', 'Nissan'],
      costPriceUsd: 95,
      profitMargin: 0.18,
      aiMatchNotes: 'AI Matched for Turbo Builds',
    ),
  ];

  int _cartCount = 0;

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LocaleProvider>();

    return Column(
      children: [
        Container(
          width: double.infinity,
          margin: const EdgeInsets.all(12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF171A23),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFF00E5FF).withOpacity(0.4)),
          ),
          child: Row(
            children: [
              const Icon(Icons.auto_awesome, color: Color(0xFF00E5FF)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  lp.t(
                    'متجر AI: يستورد أفضل قطع التعديل والغيار من Alibaba وAmazon بهامش ربح 20%',
                    'AI Store: Curates top mods & parts from Alibaba & Amazon with a 20% margin',
                  ),
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              Badge(
                label: Text('$_cartCount'),
                child: const Icon(Icons.shopping_cart_outlined),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: _products.length,
            itemBuilder: (_, i) {
              final p = _products[i];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Chip(label: Text(p.sourcePlatform)),
                          Text(
                            lp.formatPrice(p.sellingPriceUsd),
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFFFF5722)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(lp.isArabic ? p.titleAr : p.titleEn, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(p.aiMatchNotes, style: const TextStyle(fontSize: 12, color: Color(0xFF00E5FF))),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('${lp.t('يناسب:', 'Fits:')} ${p.compatibleMakes.join(', ')}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                          ElevatedButton(
                            onPressed: () {
                              setState(() => _cartCount++);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(lp.t('أُضيف للسلة!', 'Added to cart!'))),
                              );
                            },
                            child: Text(lp.t('أضف للسلة', 'Add to Cart')),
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
}
