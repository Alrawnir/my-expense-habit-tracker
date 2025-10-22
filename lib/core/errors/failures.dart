// lib/core/errors/failures.dart
import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure({required this.message});

  @override
  List<Object> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure() : super(message: "Server Error");
}

class CacheFailure extends Failure {
  const CacheFailure() : super(message: "Cache Error");
}

// أضف أي أنواع أخرى من الأخطاء حسب الحاجة