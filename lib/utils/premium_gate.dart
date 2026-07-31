import 'package:flutter/material.dart';

import '../screens/premium/premium_page.dart';
import 'no_animation_route.dart';

Future<void> showPremiumPaywall(BuildContext context, {String? reason}) {
  return Navigator.of(
    context,
  ).push(noAnimationRoute(builder: (_) => PremiumPage(reason: reason)));
}
