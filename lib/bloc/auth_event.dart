import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class LoginRequested extends AuthEvent {
  final String email;
  final String password;
  LoginRequested(this.email, this.password);
  @override
  List<Object> get props => [email, password];
}

class SignUpRequested extends AuthEvent {
  final String name;
  final String email;
  final String password;
  SignUpRequested(this.name, this.email, this.password);
  @override
  List<Object> get props => [name, email, password];
}

class ForgotPasswordRequested extends AuthEvent {
  final String phone;
  ForgotPasswordRequested(this.phone);
}

class VerifyOtpRequested extends AuthEvent {
  final String otpCode;
  VerifyOtpRequested(this.otpCode);
}

class ChangePasswordRequested extends AuthEvent {
  final String newPassword;
  ChangePasswordRequested(this.newPassword);
}

// --- ایونت جدید برای اثر انگشت ---
class BiometricLoginRequested extends AuthEvent {}
// این خط را به آخر فایل اضافه کنید
class TransactionAuthRequested extends AuthEvent {}