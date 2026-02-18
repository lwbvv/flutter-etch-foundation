import 'package:decimal/decimal.dart';

import 'currency.dart';

final class Price {
  Price({required this.amount, required this.currency});

  final Decimal amount;
  final Currency currency;
}

