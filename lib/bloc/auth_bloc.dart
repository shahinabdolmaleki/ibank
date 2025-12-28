import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_auth/local_auth.dart'; // پکیج local_auth
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  // نمونه‌سازی از LocalAuthentication
  final LocalAuthentication auth = LocalAuthentication();

  AuthBloc() : super(AuthInitial()) {
    
    // 1. لاگین معمولی
    on<LoginRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        await Future.delayed(const Duration(seconds: 2));
        if (event.email.isNotEmpty && event.password.isNotEmpty) {
           emit(AuthSuccess());
        } else {
           emit(AuthFailure("Please fill all fields"));
        }
      } catch (e) {
        emit(AuthFailure("Login Failed"));
      }
    });

    // 2. ثبت نام
    on<SignUpRequested>((event, emit) async {
      emit(AuthLoading());
      await Future.delayed(const Duration(seconds: 2));
      emit(AuthSuccess());
    });

    // 3. اثر انگشت (کد جدید)
    on<BiometricLoginRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        // بررسی اینکه آیا سخت‌افزار موجود است؟
        final bool canCheckBiometrics = await auth.canCheckBiometrics;
        final bool isDeviceSupported = await auth.isDeviceSupported();

        if (!canCheckBiometrics || !isDeviceSupported) {
          emit(AuthFailure("Biometric not supported on this device"));
          return;
        }

        // نمایش دیالوگ اثر انگشت
        final bool didAuthenticate = await auth.authenticate(
          localizedReason: 'Scan your fingerprint to authenticate',
          options: const AuthenticationOptions(
            biometricOnly: true, // فقط بیومتریک (بدون پین کد)
            stickyAuth: true,
          ),
        );

        if (didAuthenticate) {
          emit(AuthSuccess());
        } else {
          emit(AuthFailure("Authentication canceled"));
        }
      } catch (e) {
        emit(AuthFailure("Error: ${e.toString()}"));
      }
    });

    // 4. فراموشی رمز
    on<ForgotPasswordRequested>((event, emit) async {
      emit(AuthLoading());
      await Future.delayed(const Duration(seconds: 1));
      emit(OtpSentSuccess());
    });

    // 5. تایید کد
    on<VerifyOtpRequested>((event, emit) async {
      emit(AuthLoading());
      await Future.delayed(const Duration(seconds: 1));
      if (event.otpCode == "1234") {
        emit(OtpVerifiedSuccess());
      } else {
        emit(AuthFailure("Invalid OTP Code"));
      }
    });

    // 6. تغییر رمز
    on<ChangePasswordRequested>((event, emit) async {
      emit(AuthLoading());
      await Future.delayed(const Duration(seconds: 1));
      emit(PasswordChangedSuccess());
    });
    // ... داخل AuthBloc ...

    // 7. تایید تراکنش با اثر انگشت
    on<TransactionAuthRequested>((event, emit) async {
      // حالت لودینگ نمی‌گذاریم تا صفحه پرش نکند، فقط دیالوگ باز شود
      try {
        final bool canCheckBiometrics = await auth.canCheckBiometrics;
        final bool isDeviceSupported = await auth.isDeviceSupported();

        if (!canCheckBiometrics || !isDeviceSupported) {
          emit(AuthFailure("Biometric not supported"));
          return;
        }

        final bool didAuthenticate = await auth.authenticate(
          localizedReason: 'Please authenticate to confirm transfer',
          options: const AuthenticationOptions(
            biometricOnly: true,
            stickyAuth: true,
          ),
        );

        if (didAuthenticate) {
          emit(TransactionSuccess()); // وضعیت موفقیت تراکنش
          // بلافاصله وضعیت را ریست می‌کنیم تا برای تراکنش بعدی آماده باشد
          emit(AuthInitial()); 
        }
      } catch (e) {
        emit(AuthFailure("Authentication Error: $e"));
      }
    });
  }
}