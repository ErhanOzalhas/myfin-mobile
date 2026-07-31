import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'portfolio_profile_service.dart';

class DemoSessionService {
  DemoSessionService._();

  static final instance = DemoSessionService._();

  bool get isDemo => FirebaseAuth.instance.currentUser?.isAnonymous == true;

  Future<void> start() async {
    final credential = await FirebaseAuth.instance.signInAnonymously();
    final user = credential.user;
    if (user == null) throw StateError('Demo oturumu başlatılamadı.');

    await PortfolioProfileService.instance.initialize();
    final profile = FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('profiles')
        .doc(PortfolioProfileService.defaultProfileId);
    final marker = await profile.get();
    const demoSeedVersion = 2;
    if (marker.data()?['demoSeedVersion'] == demoSeedVersion) return;

    final batch = FirebaseFirestore.instance.batch();
    final now = DateTime.now();
    final items = profile.collection('portfolioItems');
    batch.set(items.doc('demo_akbnk'), {
      'name': 'Akbank',
      'symbol': 'AKBNK',
      'type': 'Hisse',
      'quantity': 80,
      'averagePrice': 54.80,
      'currency': 'TRY',
      'createdAt': Timestamp.fromDate(now.subtract(const Duration(days: 140))),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    batch.set(items.doc('demo_aapl'), {
      'name': 'Apple',
      'symbol': 'AAPL',
      'type': 'Hisse',
      'quantity': 5,
      'averagePrice': 214.60,
      'currency': 'USD',
      'createdAt': Timestamp.fromDate(now.subtract(const Duration(days: 210))),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    batch.set(items.doc('demo_gold'), {
      'name': 'Gram Altın',
      'symbol': 'GRAM_ALTIN',
      'type': 'Emtia',
      'quantity': 12,
      'averagePrice': 3920,
      'currency': 'TRY',
      'createdAt': Timestamp.fromDate(now.subtract(const Duration(days: 260))),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    batch.set(items.doc('demo_asels'), {
      'name': 'Aselsan',
      'symbol': 'ASELS',
      'type': 'Hisse',
      'quantity': 150,
      'averagePrice': 158.40,
      'currency': 'TRY',
      'createdAt': Timestamp.fromDate(now.subtract(const Duration(days: 180))),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    batch.set(items.doc('demo_btc'), {
      'name': 'Bitcoin',
      'symbol': 'BTC',
      'type': 'Kripto',
      'quantity': 0.008,
      'averagePrice': 104500,
      'currency': 'USD',
      'createdAt': Timestamp.fromDate(now.subtract(const Duration(days: 300))),
      'updatedAt': FieldValue.serverTimestamp(),
    });

    final transactions = profile.collection('transactions');
    batch.set(transactions.doc('demo_tx_1'), {
      'symbol': 'AKBNK',
      'assetName': 'Akbank',
      'assetType': 'Hisse',
      'type': 'Alış',
      'quantity': 80,
      'price': 54.80,
      'total': 4384,
      'currency': 'TRY',
      'transactionDate': Timestamp.fromDate(
        now.subtract(const Duration(days: 140)),
      ),
      'note': 'Uzun vadeli portföy',
      'createdAt': FieldValue.serverTimestamp(),
    });
    batch.set(transactions.doc('demo_tx_2'), {
      'symbol': 'GRAM_ALTIN',
      'assetName': 'Gram Altın',
      'assetType': 'Emtia',
      'type': 'Alış',
      'quantity': 12,
      'price': 3920,
      'total': 47040,
      'currency': 'TRY',
      'transactionDate': Timestamp.fromDate(
        now.subtract(const Duration(days: 260)),
      ),
      'note': 'Portföy dengeleme',
      'createdAt': FieldValue.serverTimestamp(),
    });
    batch.set(transactions.doc('demo_tx_3'), {
      'symbol': 'ASELS',
      'assetName': 'Aselsan',
      'assetType': 'Hisse',
      'type': 'Alış',
      'quantity': 150,
      'price': 158.40,
      'total': 23760,
      'currency': 'TRY',
      'transactionDate': Timestamp.fromDate(
        now.subtract(const Duration(days: 180)),
      ),
      'note': 'Teknoloji ve savunma',
      'createdAt': FieldValue.serverTimestamp(),
    });
    batch.set(transactions.doc('demo_tx_4'), {
      'symbol': 'AAPL',
      'assetName': 'Apple',
      'assetType': 'Hisse',
      'type': 'Alış',
      'quantity': 5,
      'price': 214.60,
      'total': 1073,
      'currency': 'USD',
      'transactionDate': Timestamp.fromDate(
        now.subtract(const Duration(days: 210)),
      ),
      'note': 'Global teknoloji',
      'createdAt': FieldValue.serverTimestamp(),
    });
    batch.set(transactions.doc('demo_tx_5'), {
      'symbol': 'BTC',
      'assetName': 'Bitcoin',
      'assetType': 'Kripto',
      'type': 'Alış',
      'quantity': 0.008,
      'price': 104500,
      'total': 836,
      'currency': 'USD',
      'transactionDate': Timestamp.fromDate(
        now.subtract(const Duration(days: 300)),
      ),
      'note': 'Sınırlı kripto dağılımı',
      'createdAt': FieldValue.serverTimestamp(),
    });
    batch.set(profile.collection('cashMovements').doc('demo_cash'), {
      'type': 'deposit',
      'amount': 85000,
      'currency': 'TRY',
      'movementDate': Timestamp.fromDate(
        now.subtract(const Duration(days: 100)),
      ),
      'note': 'Demo başlangıç bakiyesi',
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    batch.set(profile, {
      'demoSeeded': true,
      'demoSeedVersion': demoSeedVersion,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
    await batch.commit();
  }
}
