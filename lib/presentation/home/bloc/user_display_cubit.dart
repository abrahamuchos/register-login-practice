import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:register_login_practice/domain/entities/user.dart';
import 'package:register_login_practice/domain/usecases/get_profile.dart';
import 'package:register_login_practice/service_locator.dart';

part 'user_display_state.dart';

class UserDisplayCubit extends Cubit<UserDisplayState> {
  UserDisplayCubit() : super(UserDisplayLoading());

  void display() async {
    var result = await sl<GetProfileUseCase>().call();

    result.fold(
      (error) {
        emit(UserDisplayFailure(errorMessage: error));
      },
      (data) {
        emit(UserDisplayLoaded(userEntity: data));
      },
    );
  }
}
