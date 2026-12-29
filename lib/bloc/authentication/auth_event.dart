import 'package:ai38re/bloc/product/product_event.dart';
import 'package:ai38re/model/product_model.dart';
import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class Login extends ProductEvent {
  final String email;
  final String password;

  const Login(this.email, this.password);

  @override
  List<Object?> get props => [email, password];
}

class Register extends ProductEvent {
  final String email;
  final String password;

  const Register(this.email, this.password);

  @override
  List<Object?> get props => [email, password];
}

class ForgetPassword extends ProductEvent {
  final String email;

  const ForgetPassword(this.email);

  @override
  List<Object?> get props => [email];
}
