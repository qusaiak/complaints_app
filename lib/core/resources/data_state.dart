import 'package:dio/dio.dart';

abstract class DataState<T> {
  final int? status;
  final String? message;
  final T? data;
  final DioException? error;

  const DataState({this.status, this.message, this.data, this.error});
}

class DataSuccess<T> extends DataState<T> {
  const DataSuccess(String message, T data)
    : super(message: message, data: data);
}

class DataFailed<T> extends DataState<T> {
  const DataFailed(DioException error) : super(error: error);
}

// DataState<T> processApiResponse<T>(
//   httpResponse,
//   Function(Map<String, dynamic>) createEntity,
// ) {
//   final int? status = httpResponse.data.status;
//   final data = httpResponse.data.data;
//   final message = httpResponse.data.message;
//
//   if (status == 200 || status == 201) {
//     final entity = data == "" ? "" : createEntity(data);
//     return DataSuccess(entity, message);
//   } else {
//     return DataFailed(
//       DioException(
//         error: httpResponse.response.statusMessage,
//         response: httpResponse.response,
//         type: DioExceptionType.badResponse,
//         requestOptions: httpResponse.response.requestOptions,
//       ),
//     );
//   }
// }
DataState<T> processApiResponse<T>(
    httpResponse,
    T Function(Map<String, dynamic>) createEntity,
    ) {
  final int? status = httpResponse.data.status;
  final data = httpResponse.data.data;
  final message = httpResponse.data.message;

  if (status == 200 || status == 201) {
    if (data == null) {
      // If no data, return a default T if possible, or fail
      return DataFailed(
        DioException(
          error: "No data in response",
          response: httpResponse.response,
          type: DioExceptionType.badResponse,
          requestOptions: httpResponse.response.requestOptions,
        ),
      );
    }

    // Parse entity safely
    final entity = createEntity(data as Map<String, dynamic>);
    return DataSuccess(message, entity);
  } else {
    return DataFailed(
      DioException(
        error: httpResponse.response.statusMessage,
        response: httpResponse.response,
        type: DioExceptionType.badResponse,
        requestOptions: httpResponse.response.requestOptions,
      ),
    );
  }
}

DataState<T> handleDioException<T>(DioException e) {
  return DataFailed(e);
}
