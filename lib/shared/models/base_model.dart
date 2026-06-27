/// Base model class for all API responses
abstract class BaseModel {
  /// Convert JSON to model
  static BaseModel? fromJson(dynamic json) {
    // TODO: implement fromJson
    throw UnimplementedError();
  }
  /// Convert model to JSON
  Map<String, dynamic> toJson();
}

/// Wrapper for API list responses
class PaginatedResponse<T> {
  final List<T> items;
  final int total;
  final int page;
  final int pageSize;
  final bool hasNextPage;

  PaginatedResponse({
    required this.items,
    required this.total,
    required this.page,
    required this.pageSize,
    required this.hasNextPage,
  });

  int get totalPages => (total / pageSize).ceil();

  factory PaginatedResponse.fromJson(
    dynamic json,
    T Function(dynamic) fromJsonT,
  ) {
    final itemsList = (json['items'] as List?)
            ?.map((item) => fromJsonT(item))
            .toList() ??
        [];
    final total = json['total'] as int? ?? 0;
    final page = json['page'] as int? ?? 1;
    final pageSize = json['pageSize'] as int? ?? 20;
    final hasNextPage = page < (total / pageSize).ceil();

    return PaginatedResponse(
      items: itemsList,
      total: total,
      page: page,
      pageSize: pageSize,
      hasNextPage: hasNextPage,
    );
  }
}

/// Wrapper for API responses
class ApiResponse<T> {
  final bool success;
  final T? data;
  final String? message;
  final String? code;

  ApiResponse({
    required this.success,
    this.data,
    this.message,
    this.code,
  });

  factory ApiResponse.fromJson(
    dynamic json,
    T Function(dynamic) fromJsonT,
  ) {
    return ApiResponse(
      success: json['success'] as bool? ?? false,
      data: json['data'] != null ? fromJsonT(json['data']) : null,
      message: json['message'] as String?,
      code: json['code'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data,
      'message': message,
      'code': code,
    };
  }
}
