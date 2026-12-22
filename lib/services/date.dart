import 'package:chat_app_flutter/l10n/app_localizations.dart';
import 'package:chat_app_flutter/services/snowflake_id.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

String editedTimestamp(int timestamp) {
  final dateTime = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000)
      .toLocal();
  return DateFormat.yMd().add_jm().format(dateTime);
}

String getDate(BuildContext context, SnowflakeId id) {
  final dateTime = DateTime.fromMillisecondsSinceEpoch(id.timestamp).toLocal();

  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(dateTime.year, dateTime.month, dateTime.day);

  final diff = today.difference(day).inDays;

  if (diff == 0) {
    return AppLocalizations.of(context)!.todayAt(dateTime);
  } else if (diff == 1) {
    return AppLocalizations.of(context)!.yesterdayAt(dateTime);
  } else {
    return DateFormat.yMd().add_jm().format(dateTime);
  }
}

String getDayDate(BuildContext context, SnowflakeId id) {
  final dateTime = DateTime.fromMillisecondsSinceEpoch(id.timestamp).toLocal();

  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(dateTime.year, dateTime.month, dateTime.day);

  final diff = today.difference(day).inDays;

  if (diff == 0) {
    return AppLocalizations.of(context)!.today;
  } else if (diff == 1) {
    return AppLocalizations.of(context)!.yesterday;
  } else {
    return DateFormat.yMd().format(dateTime);
  }
}

String getShortDate(SnowflakeId id) {
  final dateTime = DateTime.fromMillisecondsSinceEpoch(id.timestamp).toLocal();
  return DateFormat.Hm().format(dateTime);
}

bool isSameDay(SnowflakeId currentId, SnowflakeId nextId) {
  final c = DateTime.fromMillisecondsSinceEpoch(currentId.timestamp);
  final n = DateTime.fromMillisecondsSinceEpoch(nextId.timestamp);
  return (c.year == n.year && c.month == n.month && c.day == n.day);
}

bool isOlderThanFiveMins(SnowflakeId currentId, SnowflakeId nextId) {
  final difference = nextId.timestamp - currentId.timestamp;

  return difference > 300_000; // 5 mins in ms
}
