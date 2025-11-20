import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:nas_iii/core/api/api_constants.dart';
import 'package:nas_iii/core/utils/app_logger.dart';

class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;


  Future<User?> signInWithGoogle() async {
    try {
      final googleSignIn = GoogleSignIn(
        clientId: Platform.isIOS ? ApiConstants.googleLogin : null,
      );

      // Always sign out before starting a new login flow
      await googleSignIn.signOut();

      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        AppLogger.instance.w('Google sign-in canceled by user.');
        return null;
      }

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      return userCredential.user;
    } catch (e, stack) {
      AppLogger.instance.e('Google sign-in failed: $e');
      AppLogger.instance.e('Stack trace: $stack');
      return null;
    }
  }


  Future<User?> signInWithFacebook() async {
    try {
      AppLogger.instance.i('📘 Starting Facebook sign-in flow...');
      final LoginResult loginResult = await FacebookAuth.instance.login();

      switch (loginResult.status) {
        case LoginStatus.success:
          AppLogger.instance.i('✅ Facebook login success. Fetching credentials...');
          final OAuthCredential facebookAuthCredential = FacebookAuthProvider.credential(
            loginResult.accessToken!.tokenString,
          );
          final userCredential = await _auth.signInWithCredential(facebookAuthCredential);
          AppLogger.instance.i('✅ Facebook sign-in successful: ${userCredential.user?.email}');
          return userCredential.user;

        case LoginStatus.cancelled:
          AppLogger.instance.w('🔸 Facebook login cancelled by user.');
          return null;

        case LoginStatus.failed:
          AppLogger.instance.e('⛔ Facebook login failed: ${loginResult.message}');
          return null;

        default:
          AppLogger.instance.w('⚠️ Facebook login unknown status: ${loginResult.status}');
          return null;
      }
    } catch (e, stack) {
      AppLogger.instance.e('⛔ Facebook sign-in exception: $e');
      AppLogger.instance.e('Stack trace: $stack');
      return null;
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
    await GoogleSignIn().signOut();
    await FacebookAuth.instance.logOut();
  }
}
