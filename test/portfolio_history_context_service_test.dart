import 'package:flutter_test/flutter_test.dart';
import 'package:myfin_mobile/models/portfolio_item.dart';
import 'package:myfin_mobile/models/portfolio_snapshot.dart';
import 'package:myfin_mobile/services/ai/portfolio_history_context_service.dart';
import 'package:myfin_mobile/services/portfolio_valuation_service.dart';

void main() {
  PortfolioValuation buildValuation() {
    const item = PortfolioItem(
      id: '1',
      name: 'Aselsan',
      symbol: 'ASELS',
      type: 'Hisse',
      quantity: 10,
      averagePrice: 100,
      currency: 'TRY',
    );

    return const PortfolioValuation(
      baseCurrency: 'TRY',
      items: [
        PortfolioItemValuation(
          item: item,
          costInBaseCurrency: 1000,
          currentValueInBaseCurrency: 1250,
          profitLossInBaseCurrency: 250,
          profitPercent: 25,
          hasLivePrice: true,
        ),
      ],
      totalCost: 1000,
      totalValue: 1250,
      totalProfit: 250,
      profitPercent: 25,
    );
  }

  test('builds product history context from transactions and snapshots', () {
    final service = const PortfolioHistoryContextService();
    final text = service.buildHistoricalFactsFromData(
      valuation: buildValuation(),
      question: 'ASELS geçmiş performansımı ve işlemlerimi anlat',
      transactions: [
        {
          'symbol': 'ASELS',
          'type': 'Alış',
          'quantity': 10,
          'price': 100,
          'transactionDate': DateTime(2026, 6, 1),
        },
        {
          'symbol': 'ASELS',
          'type': 'Satış',
          'quantity': 2,
          'price': 120,
          'transactionDate': DateTime(2026, 7, 1),
        },
      ],
      snapshots: [
        PortfolioSnapshot(
          dateKey: '2026-06-20',
          capturedAt: DateTime(2026, 6, 20),
          totalValue: 1000,
          totalCost: 900,
          profitLoss: 100,
          assetCount: 1,
          categoryValues: {'Hisse': 1000},
        ),
        PortfolioSnapshot(
          dateKey: '2026-07-20',
          capturedAt: DateTime(2026, 7, 20),
          totalValue: 1250,
          totalCost: 1000,
          profitLoss: 250,
          assetCount: 1,
          categoryValues: {'Hisse': 1250},
        ),
      ],
    );

    expect(text, contains('Odak kalemler: ASELS'));
    expect(text, contains('Toplam ilgili işlem: 2'));
    expect(text, contains('ASELS: alış=1, satış=1'));
    expect(text, contains('30 gün değişim'));
    expect(text, contains('Son snapshot: 20.07.2026'));
    expect(text, contains('Kapanıştan bugüne yatırım değişimi'));
    expect(text, contains('Bu eski kapanış kaydında ürün bazlı değerler yok'));
  });

  test('compares current products with the latest locked close', () {
    final service = const PortfolioHistoryContextService();
    final text = service.buildHistoricalFactsFromData(
      valuation: buildValuation(),
      question: 'Bugün en çok hangi ürün değer kazandı?',
      transactions: const [],
      snapshots: [
        PortfolioSnapshot(
          dateKey: '2026-07-26',
          capturedAt: DateTime(2026, 7, 26, 23, 59),
          totalValue: 1100,
          totalCost: 1000,
          profitLoss: 100,
          assetCount: 1,
          categoryValues: const {'Hisse': 1100},
          assetValues: const {'asels': 1100},
          assetQuantities: const {'asels': 10},
          assetNames: const {'asels': 'Aselsan'},
        ),
      ],
    );

    expect(
      text,
      contains('Kapanıştan bugüne yatırım değişimi: +150,00 TL (+13.64%)'),
    );
    expect(text, contains('ASELS (Aselsan)'));
    expect(text, contains('değişim=+150,00 TL (+13.64%)'));
    expect(text, contains('maliyet bazlı toplam kâr/zararı kullanma'));
  });

  test('does not substitute cost profit when locked close is unavailable', () {
    final service = const PortfolioHistoryContextService();

    final text = service.summarizeLatestCloseComparison(
      valuation: buildValuation(),
      snapshots: const [],
    );

    expect(text, contains('Kilitli günlük kapanış bulunmuyor'));
    expect(text, contains('maliyete göre kâr/zararı'));
  });
}
