part of 'auth_cubit.dart';

@immutable
sealed class AuthState {}

final class AppInitialState extends AuthState {}
final class AuthenticatedState extends AuthState {}
final class UnauthenticatedState extends AuthState {}