class RaceEvent {
  final String id;
  final String title;
  final String eventType;
  final String countryCode;
  final String city;
  final bool isOnline;
  final double entryFeeUsd;
  final double prizePoolUsd;

  RaceEvent({
    required this.id,
    required this.title,
    required this.eventType,
    required this.countryCode,
    required this.city,
    required this.isOnline,
    required this.entryFeeUsd,
    required this.prizePoolUsd,
  });
}

class LiveStreamRoom {
  final String id;
  final String hostName;
  final String carName;
  final String title;
  final int viewerCount;
  double totalGiftsUsd;

  LiveStreamRoom({
    required this.id,
    required this.hostName,
    required this.carName,
    required this.title,
    required this.viewerCount,
    required this.totalGiftsUsd,
  });
}

class GiftOption {
  final String id;
  final String nameAr;
  final String nameEn;
  final int coins;
  final double usdValue;

  const GiftOption({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.coins,
    required this.usdValue,
  });
}

class StoreProduct {
  final String id;
  final String sourcePlatform;
  final String titleAr;
  final String titleEn;
  final String category;
  final List<String> compatibleMakes;
  final double costPriceUsd;
  final double profitMargin;
  final String aiMatchNotes;

  double get sellingPriceUsd => costPriceUsd * (1 + profitMargin);

  StoreProduct({
    required this.id,
    required this.sourcePlatform,
    required this.titleAr,
    required this.titleEn,
    required this.category,
    required this.compatibleMakes,
    required this.costPriceUsd,
    required this.profitMargin,
    required this.aiMatchNotes,
  });
}
