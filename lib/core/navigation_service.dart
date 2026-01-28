import 'package:flutter/material.dart';

class NavigationService {
  static Future<T?> toScreen<T>(BuildContext context, Widget screen, {bool rootNavigator = false}) async {
    return Navigator.of(context, rootNavigator: rootNavigator).push<T>(MaterialPageRoute<T>(builder: (_) => screen));
  }
}
