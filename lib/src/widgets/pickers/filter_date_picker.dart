import 'package:flutter/material.dart';
import '../../models/picker_models.dart';
import '../../utils/date_formatters.dart';
import '../common/custom_picker.dart';
import '../common/picker_item.dart';

class FilterDatePicker extends StatefulWidget {
  final DateTime initialDate;
  final ValueChanged<dynamic> onDateChanged;
  final FilterType type;
  final int yearsBack;
  final bool showLaterTime;
  final WeekItemBuilder? weekItemBuilder;

  const FilterDatePicker({
    super.key,
    this.yearsBack = 3,
    required this.showLaterTime,
    required this.type,
    required this.initialDate,
    required this.onDateChanged,
    this.weekItemBuilder,
  });

  @override
  State<FilterDatePicker> createState() => _FilterDatePickerState();
}

class _FilterDatePickerState extends State<FilterDatePicker> {
  List<String> _weekList = [];
  int _initialWeekIndex = 0;
  late int _selectedYear;
  late int _selectedMonth;

  @override
  void initState() {
    super.initState();
    _initializeState();
  }

  void _initializeState() {
    switch (widget.type) {
      case FilterType.week:
        _weekList = generateWeeksList(
            widget.initialDate, widget.yearsBack, widget.showLaterTime);
        _initialWeekIndex = _weekList.indexWhere((week) {
          final weekTime = parseWeekValue(week);
          final start = weekTime["startTime"]!;
          final end = weekTime["endTime"]!.add(const Duration(days: 1));
          return widget.initialDate.isAfter(start.subtract(const Duration(seconds: 1))) &&
              widget.initialDate.isBefore(end);
        });
        if (_initialWeekIndex == -1) _initialWeekIndex = _weekList.length - 1;
        break;
      case FilterType.year:
        _selectedYear = widget.initialDate.year;
        break;
      case FilterType.month:
        _selectedYear = widget.initialDate.year;
        _selectedMonth = widget.initialDate.month;
        break;
    }
  }

  void _onFilterChanged() {
    late Map<String, int> resDate;
    if (widget.type == FilterType.year) {
      resDate = {"year": _selectedYear};
    } else if (widget.type == FilterType.month) {
      resDate = {"year": _selectedYear, "month": _selectedMonth};
    }
    widget.onDateChanged(resDate);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: _buildPickerForType(),
    );
  }

  Widget _buildPickerForType() {
    switch (widget.type) {
      case FilterType.week:
        return _buildWeekPicker();
      case FilterType.month:
        return _buildMonthPicker();
      case FilterType.year:
        return _buildYearPicker();
    }
  }

  Widget _buildWeekPicker() {
    return CustomPicker(
      startValue: 0,
      endValue: _weekList.length - 1,
      initialValue: _initialWeekIndex,
      onValueChanged: (index) {
        final weekTime = parseWeekValue(_weekList[index]);
        widget.onDateChanged(weekTime);
      },
      itemBuilder: (context, value, isSelected) {
        final weekData = _weekList[value];
        if (widget.weekItemBuilder != null) {
          return widget.weekItemBuilder!(context, weekData, isSelected);
        }
        return _defaultWeekItemBuilder(context, weekData, isSelected);
      },
    );
  }

  Widget _buildMonthPicker() {
    final now = DateTime.now();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Row(
        children: [
          Expanded(
            child: CustomPicker(
              startValue: now.year - widget.yearsBack,
              endValue: now.year,
              initialValue: _selectedYear,
              onValueChanged: (value) {
                setState(() {
                  _selectedYear = value;
                  if (!widget.showLaterTime &&
                      _selectedYear == now.year &&
                      _selectedMonth > now.month) {
                    _selectedMonth = now.month;
                  }
                });
                _onFilterChanged();
              },
              itemBuilder: (context, value, isSelected) => PickerItem(
                  value: value.toString(), suffix: "年", isSelected: isSelected),
            ),
          ),
          Expanded(
            child: CustomPicker(
              startValue: 1,
              endValue: !widget.showLaterTime && _selectedYear == now.year
                  ? now.month
                  : 12,
              initialValue: _selectedMonth,
              onValueChanged: (value) {
                setState(() => _selectedMonth = value);
                _onFilterChanged();
              },
              itemBuilder: (context, value, isSelected) => PickerItem(
                  value: value.toString().padLeft(2, '0'),
                  suffix: "月",
                  isSelected: isSelected),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildYearPicker() {
    final now = DateTime.now();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0),
      child: CustomPicker(
        startValue: now.year - widget.yearsBack,
        endValue: now.year,
        initialValue: _selectedYear,
        onValueChanged: (value) {
          setState(() => _selectedYear = value);
          _onFilterChanged();
        },
        itemBuilder: (context, value, isSelected) => PickerItem(
            value: value.toString(), suffix: "年", isSelected: isSelected),
      ),
    );
  }

  // [REFACTORED] 默认的周 item 构建器也使用 RichText 优化
  Widget _defaultWeekItemBuilder(
      BuildContext context, String weekData, bool isSelected) {
    final dateRange = weekData.split("(")[0];
    final weekText = "(${weekData.split("(")[1]}";

    final Color textColor =
    isSelected ? const Color(0xFF3482FF) : Colors.black54;
    final FontWeight fontWeight =
    isSelected ? FontWeight.bold : FontWeight.normal;

    return Center(
      child: RichText(
        text: TextSpan(
          style: DefaultTextStyle.of(context).style.copyWith(
            color: textColor,
            fontWeight: fontWeight,
          ),
          children: [
            TextSpan(
              text: dateRange,
              style: TextStyle(fontSize: isSelected ? 18 : 14),
            ),
            const TextSpan(text: ' '),
            TextSpan(
              text: weekText,
              style: TextStyle(fontSize: isSelected ? 14 : 11),
            ),
          ],
        ),
      ),
    );
  }
}
