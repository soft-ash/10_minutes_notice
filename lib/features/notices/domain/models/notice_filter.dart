enum NoticeFilter {
  all,
  unread,
  exams,
  classes,
  general;

  String get translationKey => switch (this) {
    NoticeFilter.all => 'filter_all',
    NoticeFilter.unread => 'filter_unread',
    NoticeFilter.exams => 'filter_exams',
    NoticeFilter.classes => 'filter_classes',
    NoticeFilter.general => 'filter_general',
  };
}
