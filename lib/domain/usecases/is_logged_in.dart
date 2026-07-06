import 'package:register_login_practice/core/usecases/usecases.dart';
import 'package:register_login_practice/domain/repository/auth.dart';
import 'package:register_login_practice/service_locator.dart';

class IsLoggedInUseCase implements UseCase<bool, dynamic> {
  @override
  Future<bool> call({param}) {
    return sl<AuthRepository>().isLoggedIn();
  }
}
