import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kalis/l10n/app_localizations.dart';

extension AppDateUtils on DateTime {
  bool isSameDay(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }

  DateTime get dateOnly => DateTime(year, month, day);

  DateTime addCalendarDays(int days) {
    return isUtc
        ? DateTime.utc(year, month, day + days)
        : DateTime(year, month, day + days);
  }

  bool get isToday {
    final now = DateTime.now();
    return isSameDay(now);
  }

  bool get isPast {
    final now = DateTime.now().dateOnly;
    return dateOnly.isBefore(now);
  }

  String toShortLabel(Locale locale) {
    return DateFormat('EEE d MMM', locale.toString()).format(this);
  }

  // Formate la date en "15/01/2024"
  String toShortDate() {
    return '${day.toString().padLeft(2, '0')}/'
        '${month.toString().padLeft(2, '0')}/'
        '$year';
  }

  int daysFrom(DateTime reference) {
    final calendarDay = DateTime.utc(year, month, day);
    final referenceDay = DateTime.utc(
      reference.year,
      reference.month,
      reference.day,
    );
    return calendarDay.difference(referenceDay).inDays;
  }

  String toRelativeLabel(AppLocalizations lbl, {DateTime? reference}) {
    final days = daysFrom(reference ?? DateTime.now());
    final referenceIsToday = reference == null;
    if (days == 0) return lbl.today;
    if (days == 1) return referenceIsToday ? lbl.tomorrow : lbl.dayAfter;
    if (days == -1) return referenceIsToday ? lbl.yesterday : lbl.dayBefore;
    if (days > 0) {
      return referenceIsToday ? lbl.inDays(days) : lbl.daysAfter(days);
    }
    return referenceIsToday
        ? lbl.daysAgo(days.abs())
        : lbl.daysBefore(days.abs());
  }
}
