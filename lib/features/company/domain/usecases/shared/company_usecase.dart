import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/company/domain/entities/shared/company_failure.dart';

/// Base contract for `company` use cases returning a typed [CompanyFailure].
abstract class CompanyUseCase<T, Params> {
  const CompanyUseCase();

  Future<Either<CompanyFailure, T>> call(
    Params params, {
    RequestCancellation? cancellation,
  });
}

/// Base contract for parameterless `company` use cases returning a typed
/// [CompanyFailure].
abstract class CompanyNoParamsUseCase<T> {
  const CompanyNoParamsUseCase();

  Future<Either<CompanyFailure, T>> call({RequestCancellation? cancellation});
}
