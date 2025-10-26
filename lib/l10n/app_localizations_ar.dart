// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get home => 'الصفحة الرئيسية';

  @override
  String get batteryLevel => 'مستوى البطارية';

  @override
  String timeTillFull(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString دقائق',
      one: 'دقيقة واحدة',
      zero: 'صفر دقيقة',
    );
    return 'يتم الشحن: سيكتمل الشحن خلال $_temp0';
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
      other: '$countString دقائق',
      one: 'دقيقة واحدة',
      zero: 'صفر دقيقة',
    );
    return 'الوقت المتبقي حتى تفرغ البطارية: $_temp0';
  }
}
