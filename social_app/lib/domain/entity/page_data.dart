class PageData<T> {
  final int currentPage;
  final int limit;
  final int? prevPage;
  final int? nextPage;
  final int allPages;
  final List<T> items;

  PageData({
    required this.currentPage,
    required this.limit,
    required this.prevPage,
    required this.nextPage,
    required this.allPages,
    required this.items,
  });

  factory PageData.empty() => PageData(
        currentPage: -1,
        limit: 0,
        prevPage: 0,
        nextPage: 0,
        allPages: 0,
        items: [],
      );

  PageData<T> copyWith({
    int? currentPage,
    int? limit,
    int? prevPage,
    int? nextPage,
    int? allPages,
    List<T>? items,
  }) {
    return PageData<T>(
      currentPage: currentPage ?? this.currentPage,
      limit: limit ?? this.limit,
      prevPage: prevPage ?? this.prevPage,
      nextPage: nextPage ?? this.nextPage,
      allPages: allPages ?? this.allPages,
      items: items ?? this.items,
    );
  }
}
