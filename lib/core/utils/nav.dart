import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Nav {
  static void pushOnce(BuildContext context, String route, {Object? extra}) {
    context.push(route, extra: extra);
  }

  static void goBack(BuildContext context, {String? fallback}) {
    if (Navigator.of(context).canPop()) {
      context.pop();
    } else if (fallback != null) {
      context.go(fallback);
    } else {
      context.go('/home');
    }
  }

  static void goReset(BuildContext context, String route, {Object? extra}) {
    context.go(route, extra: extra);
  }
}
