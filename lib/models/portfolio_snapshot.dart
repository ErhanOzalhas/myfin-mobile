import 'package:cloud_firestore/cloud_firestore.dart';

class PortfolioSnapshot {
  const PortfolioSnapshot({
    required this.dateKey,
    required this.capturedAt,
    required this.totalValue,
    required this.totalCost,
    required this.profitLoss,
    required this.assetCount,
    required this.categoryValues,
    this.assetValues = const <String, double>{},
    this.assetQuantities = const <String, double>{},
    this.assetNames = const <String, String>{},
  });

  final String dateKey;
  final DateTime capturedAt;
  final double totalValue;
  final double totalCost;
  final double profitLoss;
  final int assetCount;
  final Map<String, double> categoryValues;
  final Map<String, double> assetValues;
  final Map<String, double> assetQuantities;
  final Map<String, String> assetNames;

  factory PortfolioSnapshot.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> document,
  ) {
    final data = document.data() ?? const <String, dynamic>{};
    final rawCategories = data['categoryValues'];
    final categories = <String, double>{};
    if (rawCategories is Map) {
      for (final entry in rawCategories.entries) {
        categories[entry.key.toString()] = _asDouble(entry.value);
      }
    }
    final assetValues = _doubleMap(data['assetValues']);
    final assetQuantities = _doubleMap(data['assetQuantities']);
    final assetNames = _stringMap(data['assetNames']);

    final rawCapturedAt = data['capturedAt'];
    return PortfolioSnapshot(
      dateKey: document.id,
      capturedAt: rawCapturedAt is Timestamp
          ? rawCapturedAt.toDate()
          : DateTime.tryParse(document.id) ?? DateTime.now(),
      totalValue: _asDouble(data['totalValue']),
      totalCost: _asDouble(data['totalCost']),
      profitLoss: _asDouble(data['profitLoss']),
      assetCount: (data['assetCount'] as num?)?.toInt() ?? 0,
      categoryValues: categories,
      assetValues: assetValues,
      assetQuantities: assetQuantities,
      assetNames: assetNames,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'dateKey': dateKey,
      'timezone': 'Europe/Istanbul',
      'capturedAt': Timestamp.fromDate(capturedAt),
      'totalValue': totalValue,
      'totalCost': totalCost,
      'profitLoss': profitLoss,
      'assetCount': assetCount,
      'categoryValues': categoryValues,
      'assetValues': assetValues,
      'assetQuantities': assetQuantities,
      'assetNames': assetNames,
    };
  }

  static double _asDouble(dynamic value) {
    return value is num ? value.toDouble() : double.tryParse('$value') ?? 0;
  }

  static Map<String, double> _doubleMap(dynamic raw) {
    final result = <String, double>{};
    if (raw is Map) {
      for (final entry in raw.entries) {
        result[entry.key.toString()] = _asDouble(entry.value);
      }
    }
    return result;
  }

  static Map<String, String> _stringMap(dynamic raw) {
    final result = <String, String>{};
    if (raw is Map) {
      for (final entry in raw.entries) {
        result[entry.key.toString()] = entry.value?.toString() ?? '';
      }
    }
    return result;
  }
}
