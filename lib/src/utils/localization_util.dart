// lib/src/utils/localization_util.dart

/// 一个简单的本地化工具类，用于管理中英文文本。
class PickerLocalizations {
  final bool isEn;

  PickerLocalizations({this.isEn = false});

  // 通用按钮
  String get cancel => isEn ? 'Cancel' : '取消';
  String get confirm => isEn ? 'Confirm' : '确定';

  // Picker 默认标题
  String get editDateTitle => isEn ? 'Edit Date' : '编辑日期';
  String get filterDateTitle => isEn ? 'Filter Time' : '筛选时间';
  String get editTimeTitle => isEn ? 'Edit Reminder Time' : '编辑提醒时间';
  String get startTimeTitle => isEn ? 'Edit Start Time' : '编辑开始时间';
  String get endTimeTitle => isEn ? 'Edit End Time' : '编辑结束时间';

  // 日期单位后缀
  String get year => isEn ? 'Year' : '年';
  String get month => isEn ? 'Month' : '月';
  String get day => isEn ? 'Day' : '日';
  String get hour => isEn ? 'Hour' : '时';
  String get minute => isEn ? 'Minute' : '分';

  // EditDatePicker 中的标签
  String get date => isEn ? 'Date' : '日期';
  String get time => isEn ? 'Time' : '时刻';

  // FilterDatePicker (Week) 中的标签
  String get thisWeek => isEn ? 'This Week' : '本周';
  String week(int weekNumber) => isEn ? 'Week $weekNumber' : '第$weekNumber周';
}
