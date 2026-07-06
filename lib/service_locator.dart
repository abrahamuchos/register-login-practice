import 'package:get_it/get_it.dart';
import 'package:register_login_practice/core/network/dio_client.dart';
import 'package:register_login_practice/data/repository/auth.dart';
import 'package:register_login_practice/data/repository/user.dart';
import 'package:register_login_practice/data/source/auth_api_service.dart';
import 'package:register_login_practice/data/source/auth_local_service.dart';
import 'package:register_login_practice/data/source/user_api_service.dart';
import 'package:register_login_practice/domain/repository/auth.dart';
import 'package:register_login_practice/domain/repository/user.dart';
import 'package:register_login_practice/domain/usecases/get_profile.dart';
import 'package:register_login_practice/domain/usecases/is_logged_in.dart';
import 'package:register_login_practice/domain/usecases/login.dart';
import 'package:register_login_practice/domain/usecases/logout.dart';
import 'package:register_login_practice/domain/usecases/signup.dart';

GetIt sl = GetIt.instance;

void setUpServiceLocator() {
  sl.registerSingleton<DioClient>(DioClient());

  //Service
  sl.registerSingleton<AuthApiService>(AuthApiServiceImpl());
  sl.registerSingleton<AuthLocalService>(AuthLocalServiceImpl());
  sl.registerSingleton<UserApiService>(UserApiServiceImpl());

  //Repositories
  sl.registerSingleton<AuthRepository>(AuthRepositoryImpl());
  sl.registerSingleton<UserRepository>(UserRepositoryImpl());

  //Use cases
  sl.registerSingleton<SignupUseCase>(SignupUseCase());
  sl.registerSingleton<IsLoggedInUseCase>(IsLoggedInUseCase());
  sl.registerSingleton<GetProfileUseCase>(GetProfileUseCase());
  sl.registerSingleton<LogoutUseCase>(LogoutUseCase());
  sl.registerSingleton<LoginUseCase>(LoginUseCase());
}
