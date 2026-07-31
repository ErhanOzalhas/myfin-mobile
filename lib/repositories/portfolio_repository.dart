import 'dart:async';

import '../models/portfolio_item.dart';
import '../services/firestore_service.dart';
import '../services/portfolio_profile_service.dart';
import 'cash_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PortfolioRepository {
  PortfolioRepository._();

  static final PortfolioRepository instance = PortfolioRepository._();

  final FirestoreService _firestore = FirestoreService.instance;
  final StreamController<List<PortfolioItem>> _portfolioController =
      StreamController<List<PortfolioItem>>.broadcast();
  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>?
  _portfolioSubscription;
  List<PortfolioItem>? _latestPortfolio;
  String? _latestPortfolioProfileId;
  Object? _latestPortfolioError;
  StackTrace? _latestPortfolioStackTrace;

  void _ensurePortfolioStreamStarted() {
    _portfolioSubscription ??= _firestore.watchPortfolioItems().listen(
      (snapshot) {
        final items = snapshot.docs
            .map(PortfolioItem.fromFirestore)
            .toList(growable: false);
        _latestPortfolio = items;
        _latestPortfolioProfileId =
            PortfolioProfileService.instance.activeProfileId.value;
        _latestPortfolioError = null;
        _latestPortfolioStackTrace = null;
        _portfolioController.add(items);
      },
      onError: (Object error, StackTrace stackTrace) {
        _latestPortfolioError = error;
        _latestPortfolioStackTrace = stackTrace;
        _portfolioController.addError(error, stackTrace);
      },
    );
  }

  Stream<List<PortfolioItem>> watchPortfolio() {
    _ensurePortfolioStreamStarted();

    // Açılış ön yükleyicisi `.first` ile ilk olayı tüketip ayrıldıktan sonra
    // ekrana bağlanan StreamBuilder'lar da son portföyü hemen alabilmeli.
    // Sıradan broadcast stream geçmiş olayı tekrar etmediği için ekran
    // sonsuza kadar loading durumunda kalabiliyordu.
    return Stream<List<PortfolioItem>>.multi((controller) {
      final latest = _latestPortfolio;
      final latestError = _latestPortfolioError;
      final activeProfileId =
          PortfolioProfileService.instance.activeProfileId.value;
      if (latest != null && _latestPortfolioProfileId == activeProfileId) {
        controller.add(latest);
      } else if (latestError != null) {
        controller.addError(latestError, _latestPortfolioStackTrace);
      }

      final subscription = _portfolioController.stream.listen(
        controller.add,
        onError: controller.addError,
        onDone: controller.close,
      );
      controller.onCancel = subscription.cancel;
    });
  }

  Future<void> addPortfolioItem(PortfolioItem item) async {
    await _firestore.addPortfolioItem(item.toFirestore());
  }

  Future<void> updatePortfolioItem(PortfolioItem item) async {
    await _firestore.updatePortfolioItem(item.id, item.toFirestore());
  }

  Future<void> deletePortfolioItem(String id) async {
    await _firestore.deletePortfolioItem(id);
  }

  Future<void> replacePortfolioItems(
    Iterable<String> existingIds,
    Iterable<PortfolioItem> items,
  ) {
    return _firestore.replacePortfolioItems(
      existingIds,
      items.map((item) => item.toFirestore()),
    );
  }

  Future<String> addTransaction(Map<String, dynamic> data) async {
    final reference = await _firestore.addTransaction(data);
    return reference.id;
  }

  Future<void> updateTransaction(String id, Map<String, dynamic> data) async {
    await _firestore.updateTransaction(id, data);
  }

  Future<void> deleteTransaction(String id) async {
    await CashRepository.instance.syncTransactionMovement(
      transactionId: id,
      transactionType: 'Alış',
      usesCash: false,
      amountTry: 0,
      date: DateTime.now(),
      symbol: '',
    );
    await _firestore.deleteTransaction(id);
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> watchTransactions() {
    return _firestore.watchTransactions();
  }
}
