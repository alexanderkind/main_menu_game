import 'package:flutter/widgets.dart';
import 'package:game_main_menu/generated/l10n.dart';

extension ContextLocalization on BuildContext {
  AppLocalization get loc => AppLocalization.of(this);
}
