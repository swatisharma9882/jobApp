class PaginationRequest {
  final int page;
  final int limit;

  PaginationRequest({required this.page, required this.limit});

  Map<String, dynamic> toJson() {
    return {
      "page": page,
      "limit": limit,
    };
  }
}
