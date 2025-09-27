String formatPostSubCounter(int count) {
  if (count > 100000) {
    final str = '$count';
    return '${str.substring(0, str.length - 3)} k';
  } else if (count >= 1000) {
    final str = '$count';
    return '${str.substring(0, str.length - 3)},${str.substring(str.length - 3)}';
  } else {
    return count.toString();
  }
}
