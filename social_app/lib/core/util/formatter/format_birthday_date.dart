String formatBirthdayDate(DateTime date, [String sep = '/']) {
  return '${date.day.toString().padLeft(2, '0')}$sep${date.month.toString().padLeft(2, '0')}$sep${date.year}';
}
