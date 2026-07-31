import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AccountService {
  AccountService({FirebaseFunctions? functions})
    : _functions =
          functions ?? FirebaseFunctions.instanceFor(region: 'europe-west1');

  final FirebaseFunctions _functions;

  Future<void> deleteCurrentAccount() async {
    final callable = _functions.httpsCallable('myFinDeleteAccount');
    await callable.call<Map<String, dynamic>>();
    await FirebaseAuth.instance.signOut();
  }
}
