import 'package:flutter/material.dart';

/// 定义选择器的几种工作模式
enum PickerMode {
  /// 编辑完整日期和时间
  editDate,
  /// 按 周/月/年 筛选
  filterDate,
  /// 仅编辑时间（时:分）
  editTime,
  /// 编辑开始日期（年月日）
  startTime,
  /// 编辑结束日期（年月日）
  endTime,
}

/// 定义筛选器的类型
enum FilterType { week, month, year }

/// Builder function for custom week item UI.
/// [context] - The build context.
/// [weekData] - The raw string data for the week (e.g., "2024.01.01~2024.01.07(本周)").
/// [isSelected] - Whether this item is currently selected.
typedef WeekItemBuilder = Widget Function(
    BuildContext context, String weekData, bool isSelected);

/// 时间选择结果（仅时:分）
class TimeResult {
  final int hour;
  final int minute;

  const TimeResult({required this.hour, required this.minute});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TimeResult &&
          runtimeType == other.runtimeType &&
          hour == other.hour &&
          minute == other.minute;

  @override
  int get hashCode => hour.hashCode ^ minute.hashCode;

  @override
  String toString() => 'TimeResult(hour: $hour, minute: $minute)';
}

/// 周筛选结果
class WeekFilterResult {
  final DateTime startTime;
  final DateTime endTime;

  const WeekFilterResult({required this.startTime, required this.endTime});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WeekFilterResult &&
          runtimeType == other.runtimeType &&
          startTime == other.startTime &&
          endTime == other.endTime;

  @override
  int get hashCode => startTime.hashCode ^ endTime.hashCode;

  @override
  String toString() => 'WeekFilterResult(startTime: $startTime, endTime: $endTime)';
}

/// 年筛选结果
class YearFilterResult {
  final int year;

  const YearFilterResult({required this.year});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is YearFilterResult &&
          runtimeType == other.runtimeType &&
          year == other.year;

  @override
  int get hashCode => year.hashCode;

  @override
  String toString() => 'YearFilterResult(year: $year)';
}

/// 月筛选结果
class MonthFilterResult {
  final int year;
  final int month;

  const MonthFilterResult({required this.year, required this.month});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MonthFilterResult &&
          runtimeType == other.runtimeType &&
          year == other.year &&
          month == other.month;

  @override
  int get hashCode => year.hashCode ^ month.hashCode;

  @override
  String toString() => 'MonthFilterResult(year: $year, month: $month)';
}

