import 'package:m_kemet/core/error/exceptions.dart';

class Failure {
  final ServerException serverException;

  const Failure(this.serverException);
}

class ServerFailure extends Failure {
  const ServerFailure(super.serverException);
}
