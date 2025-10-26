// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get home => 'Home pagina';

  @override
  String get batteryLevel => 'Batterij percentage';

  @override
  String timeTillFull(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString minuten',
      one: '1 minuut',
      zero: 'nul minuten',
    );
    return 'Wordt opgeladen: over $_temp0 is de batterij vol';
  }

  @override
  String timeTillEmpty(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString minuten',
      one: '1 minuut',
      zero: 'nul minuten',
    );
    return 'Over $_temp0 is de batterij leeg';
  }
}
