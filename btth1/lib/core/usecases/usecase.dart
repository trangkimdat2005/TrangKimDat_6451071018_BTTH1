/// Base contract for application use cases.
abstract class UseCase<Result, Params> {
  Future<Result> call(Params params);
}

/// Use case without input parameters.
class NoParams {
  const NoParams();
}
