import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable {
  @override
  List<Object> get props => [];
}

class AuthInitial extends AuthState {}
class AuthLoading extends AuthState {}
class AuthSuccess extends AuthState {}
class AuthFailure extends AuthState {
  final String error;
  AuthFailure(this.error);
}

// --- وضعیت‌های جدید ---
class OtpSentSuccess extends AuthState {} // وقتی کد ارسال شد
class OtpVerifiedSuccess extends AuthState {} // وقتی کد تایید شد
class PasswordChangedSuccess extends AuthState {} // وقتی رمز عوض
class TransactionSuccess extends AuthState {} 