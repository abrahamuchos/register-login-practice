part of 'user_display_cubit.dart';

@immutable
sealed class UserDisplayState {}

final class UserDisplayLoading extends UserDisplayState {}

final class UserDisplayLoaded extends UserDisplayState{
  final UserEntity userEntity;

  UserDisplayLoaded({required this.userEntity});
}

final class UserDisplayFailure extends UserDisplayState {
  final String errorMessage;

  UserDisplayFailure({required this.errorMessage});
}

