class BaseResponseModel<T> {
  final int? status;
  final String? message;
  final T? data;

  const BaseResponseModel({this.status, this.message, this.data});

  // Generic fromJson with a parser function for T
  factory BaseResponseModel.fromJson(
      Map<String, dynamic> map,
      T Function(Map<String, dynamic>) fromJsonT,
      ) {
    final dataMap = map['data'] as Map<String, dynamic>?;
    return BaseResponseModel(
      status: map['status'] ?? 0,
      message: map['message'] ?? '',
      data: dataMap != null ? fromJsonT(dataMap) : null,
    );
  }
}
