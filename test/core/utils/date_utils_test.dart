import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:kalis/core/utils/date_utils.dart';

void main() async {
  await initializeDateFormatting('en');
  await initializeDateFormatting('fr');

  group('AppDateUtils', () {
    test('formats short labels using the requested locale', () {
      final date = DateTime(2024, 1, 15);

      expect(date.toShortLabel(const Locale('en')), 'Mon 15 Jan');
      expect(date.toShortLabel(const Locale('fr')), 'lun. 15 janv.');
    });

    test('adds calendar days across a daylight-saving transition', () {
      final transitionDay = DateTime(2026, 10, 25);
      final days = List.generate(4, transitionDay.addCalendarDays);

      expect(days.map((date) => date.day), [25, 26, 27, 28]);
      expect(days.map((date) => date.hour), [0, 0, 0, 0]);
    });

    test('counts three calendar days despite a 24-hour boundary shift', () {
      final lastTraining = DateTime(2026, 10, 25);
      final referenceDay = DateTime(2026, 10, 28, 23);

      expect(referenceDay.daysFrom(lastTraining), 3);
    });
  });
}
