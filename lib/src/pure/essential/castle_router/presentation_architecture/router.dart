import 'package:flutter/material.dart';

abstract class Router {
  void pop(BuildContext context);

  void popUntil(BuildContext context, RoutePredicate predicate);
}