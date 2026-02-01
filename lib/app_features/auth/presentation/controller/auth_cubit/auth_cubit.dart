import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:pharmacy/app_features/auth/domain/entities/google_login_entity.dart';
import 'package:pharmacy/app_features/auth/domain/usecases/google_login_usecase.dart';
import 'package:pharmacy/app_features/auth/presentation/controller/auth_cubit/auth_states.dart';

class AuthCubit extends Cubit<AuthState> {
  final GoogleLoginUseCase kGoogleLoginUseCase;

  AuthCubit({required this.kGoogleLoginUseCase}) : super(AuthInitialState());

  static AuthCubit get(context) => BlocProvider.of<AuthCubit>(context);
  GoogleLoginResponseEntity? googleLoginResponseEntity;
  String? access_provider_token;

  void googleLoginMithode() async {
    emit(GoogleLoginLoadingState());

    final response = await kGoogleLoginUseCase(
      GoogleLoginParameters(idToken: access_provider_token!),
    );

    response.fold(
      (failure) {
        debugPrint('Failure: GoogleLoginErrorState');
        emit(GoogleLoginErrorState());
      },
      (r) {
        googleLoginResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(GoogleLoginSucssesState(message: r.message!));
      },
    );
  }

  Future<UserCredential> signInWithGoogle(context) async {
    await GoogleSignIn().signOut();
    // Trigger the authentication flow
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

    // Obtain the auth details from the request
    final GoogleSignInAuthentication? googleAuth =
        await googleUser?.authentication;
    final String accessToken = googleAuth!.idToken!;
    access_provider_token = accessToken;
    // Now you can pass this accessToken to your backend
    log('idToken:$accessToken');
    // Create a new credential
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );
    print(credential.accessToken!);

    // Once signed in, return the UserCredential
    return await FirebaseAuth.instance.signInWithCredential(credential);
  }
}
