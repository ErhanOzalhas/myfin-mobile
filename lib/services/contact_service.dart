import 'package:cloud_functions/cloud_functions.dart';

class ContactService {
  ContactService({FirebaseFunctions? functions})
    : _functions =
          functions ?? FirebaseFunctions.instanceFor(region: 'europe-west1');

  final FirebaseFunctions _functions;

  Future<void> send({
    required String name,
    required String email,
    required String category,
    required String message,
  }) async {
    final callable = _functions.httpsCallable('myFinContact');
    await callable.call<Map<String, dynamic>>({
      'name': name.trim(),
      'email': email.trim(),
      'category': category.trim(),
      'message': message.trim(),
    });
  }
}
