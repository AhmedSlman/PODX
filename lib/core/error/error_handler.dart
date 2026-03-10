import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';
import 'failures.dart';
import 'exceptions.dart';

/// Converts exceptions to failures
class ErrorHandler {
  /// Convert DioException to Failure
  static Failure handleDioException(DioException error, BuildContext? context) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return TimeoutFailure(
          originalError: error,
          stackTrace: error.stackTrace,
        );

      case DioExceptionType.badResponse:
        return _handleResponseError(error, context);

      case DioExceptionType.connectionError:
        if (error.error is SocketException) {
          return NoInternetFailure(
            originalError: error,
            stackTrace: error.stackTrace,
          );
        }
        return NetworkFailure(
          originalError: error,
          stackTrace: error.stackTrace,
        );

      case DioExceptionType.cancel:
        return UnknownFailure(
          message: context?.l10n.requestCancelled,
          code: 'REQUEST_CANCELLED',
        );

      case DioExceptionType.badCertificate:
        return NetworkFailure(
          message: context?.l10n.badCertificate,
          code: 'BAD_CERTIFICATE',
        );

      case DioExceptionType.unknown:
        if (error.error is SocketException) {
          return NoInternetFailure(
            originalError: error,
            stackTrace: error.stackTrace,
          );
        }
        return UnknownFailure(
          message: error.message,
          originalError: error,
          stackTrace: error.stackTrace,
        );
    }
  }

  /// Handle HTTP response errors based on status code
  static Failure _handleResponseError(
    DioException error,
    BuildContext? context,
  ) {
    final statusCode = error.response?.statusCode;
    final data = error.response?.data;

    // Extract message from response
    String? message;
    Map<String, List<String>>? validationErrors;

    if (data is Map<String, dynamic>) {
      // Handle various backend error formats
      message =
          data['message']?.toString() ??
          data['msg']?.toString() ??
          (data['error'] is Map
              ? data['error']['message']?.toString()
              : data['error']?.toString());

      // Extract validation errors
      if (data['errors'] is Map) {
        final errorsMap = data['errors'] as Map;
        validationErrors = errorsMap.map(
          (key, value) => MapEntry(
            key.toString(),
            value is List
                ? value.map((e) => e.toString()).toList()
                : [value.toString()],
          ),
        );

        // If no top-level message, use the first validation error
        if (message == null || message.isEmpty) {
          if (validationErrors.isNotEmpty) {
            message = validationErrors.values.first.first;
          }
        }
      }
    } else if (data is String && data.isNotEmpty) {
      message = data;
    }

    switch (statusCode) {
      case 400:
        return BadRequestFailure(
          message: message,
          originalError: error,
          stackTrace: error.stackTrace,
        );

      case 401:
        return AuthFailure(
          message: message,
          originalError: error,
          stackTrace: error.stackTrace,
        );

      case 403:
        return PermissionFailure(
          message: message,
          originalError: error,
          stackTrace: error.stackTrace,
        );

      case 404:
        return NotFoundFailure(
          message: message,
          originalError: error,
          stackTrace: error.stackTrace,
        );

      case 422:
        return ValidationFailure(
          message: message,
          errors: validationErrors,
          originalError: error,
          stackTrace: error.stackTrace,
        );

      case 429:
        return ServerFailure(
          message: context?.l10n.tooManyRequests,
          code: 'TOO_MANY_REQUESTS',
        );

      case 500:
      case 502:
      case 503:
      case 504:
        return ServerFailure(
          message: message,
          statusCode: statusCode,
          originalError: error,
          stackTrace: error.stackTrace,
        );

      default:
        return UnknownFailure(
          message: message ?? context?.l10n.unexpectedErrorOccurred,
          code: 'HTTP_$statusCode',
          originalError: error,
          stackTrace: error.stackTrace,
        );
    }
  }

  /// Convert app exceptions to failures
  static Failure handleException(
    Exception exception, [
    StackTrace? stackTrace,
    BuildContext? context,
  ]) {
    if (exception is AppException) {
      return _mapExceptionToFailure(exception, stackTrace);
    }

    if (exception is DioException) {
      return handleDioException(exception, context);
    }

    if (exception is SocketException) {
      return NoInternetFailure(
        originalError: exception,
        stackTrace: stackTrace,
      );
    }

    if (exception is FormatException) {
      return UnknownFailure(
        message: context?.l10n.dataFormatError,
        code: 'FORMAT_ERROR',
      );
    }

    return UnknownFailure(
      message: exception.toString(),
      originalError: exception,
      stackTrace: stackTrace,
    );
  }

  /// Map AppException to Failure
  static Failure _mapExceptionToFailure(
    AppException exception,
    StackTrace? stackTrace,
  ) {
    if (exception is ServerException) {
      return ServerFailure(
        message: exception.message,
        code: exception.code,
        originalError: exception.originalError,
        stackTrace: stackTrace,
      );
    }

    if (exception is NetworkException) {
      return NetworkFailure(
        message: exception.message,
        code: exception.code,
        originalError: exception.originalError,
        stackTrace: stackTrace,
      );
    }

    if (exception is CacheException) {
      return CacheFailure(
        message: exception.message,
        code: exception.code,
        originalError: exception.originalError,
        stackTrace: stackTrace,
      );
    }

    if (exception is UnauthorizedException) {
      return AuthFailure(
        message: exception.message,
        code: exception.code,
        originalError: exception.originalError,
        stackTrace: stackTrace,
      );
    }

    if (exception is ForbiddenException) {
      return PermissionFailure(
        message: exception.message,
        code: exception.code,
        originalError: exception.originalError,
        stackTrace: stackTrace,
      );
    }

    if (exception is NotFoundException) {
      return NotFoundFailure(
        message: exception.message,
        code: exception.code,
        originalError: exception.originalError,
        stackTrace: stackTrace,
      );
    }

    if (exception is ValidationException) {
      return ValidationFailure(
        message: exception.message,
        code: exception.code,
        errors: exception.errors,
        originalError: exception.originalError,
        stackTrace: stackTrace,
      );
    }

    if (exception is TimeoutException) {
      return TimeoutFailure(
        message: exception.message,
        code: exception.code,
        originalError: exception.originalError,
        stackTrace: stackTrace,
      );
    }

    if (exception is BadRequestException) {
      return BadRequestFailure(
        message: exception.message,
        code: exception.code,
        originalError: exception.originalError,
        stackTrace: stackTrace,
      );
    }

    return UnknownFailure(
      message: exception.message,
      code: exception.code,
      originalError: exception.originalError,
      stackTrace: stackTrace,
    );
  }
}
