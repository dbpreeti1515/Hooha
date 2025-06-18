import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';


class FirebaseAuthService {
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  Future<User?> getCurrentUser() async {
    return firebaseAuth.currentUser;
  }

  Future<bool> isUserLoggedIn() async {
    try {
      User? user = firebaseAuth.currentUser;
      return user != null;
    } catch (e) {
      // Handle any unexpected errors
      // MySnackBar.showError(
      //     message: 'Failed to check login status: ${e.toString()}');
      print('Failed to check login status: ${e.toString()}');
      return false;
    }
  }

  Future<void> loginWithEmail(String email, String password, GoRouter router) async {
    try {
      UserCredential userCredential = await firebaseAuth
          .signInWithEmailAndPassword(email: email, password: password);
      User? user = userCredential.user;
      if(user != null) {
        DocumentSnapshot userDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get();
        if(userDoc.exists) {
          bool isProfileComplete = userDoc['isProfileComplete'] ?? false;
          if(isProfileComplete) {
            // router.pushReplacementNamed(RouteConstants.dashboardScreen);
          } else {
            // router.pushReplacementNamed(RouteConstants.gender);
          }
          print('Login successful: $user');
        }
      }
      // userCredential.user?.email != null ? router.pushReplacementNamed(RouteConstants.dashboardScreen) : null;
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  // Future<AppUser?> loginWithEmailPassword(
  //     {String? email, String? password}) async {
  //   try {
  //     // attempt sign in
  //     UserCredential userCredential =
  //     await firebaseAuth.signInWithEmailAndPassword(
  //         email: email.toString(), password: password.toString());
  //
  //     // create user
  //     AppUser user = AppUser(
  //       uid: userCredential.user!.uid,
  //       email: email.toString(),
  //       name: '',
  //     );
  //
  //     // return user
  //     return user;
  //   }
  //   // catch any errors
  //   catch (e) {
  //     throw Exception('Login failed: $e');
  //   }
  // }

  Future<void> registerWithEmail(String email, String password, GoRouter router) async {
    // if (!isValidEmail(email)) {
    //   throw BadRequestException('The email address is not valid.');
    // }
    try {
      await firebaseAuth.createUserWithEmailAndPassword(
          email: email, password: password);
      print('Registration successful: ${firebaseAuth.currentUser}');
      // router.pushNamed(RouteConstants.gender);
    } catch (e) {
      throw Exception('Registration failed: $e');
    }
  }

  Future<void> signOutUser() async {
    try {
      User user = firebaseAuth.currentUser!;
      await firebaseAuth.signOut();
      // MySnackBar.showSuccess(message: 'Signed out successfully.');
      print('Signed out successfully.');
    } catch (e) {
      // MySnackBar.showError(message: 'Sign-out failed: $e');
      print('Sign-out failed: $e');
    }
  }

  Future<void> sendEmailVerificationAndCheck({bool resend = false}) async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        throw Exception('No user is currently logged in.');
      }
      if (!user.emailVerified) {
        await user.sendEmailVerification();
        // if (!resend) {
        //   Get.toNamed(Routes.EAMIL_VERIFACTION_SCREEN, arguments: user.email);
        // }
      } else {
        // MySnackBar.showError(message: 'Email is already verified');
        return;
      }
      bool isVerified = false;
      int retries = 0;
      const maxRetries = 20; // Adjust as needed

      while (!isVerified && retries < maxRetries) {
        await Future.delayed(const Duration(seconds: 3));
        retries++;
        await user?.reload();
        user = FirebaseAuth.instance.currentUser;
        isVerified = user?.emailVerified ?? false;
      }

      if (!isVerified) {
        // throw TimeoutException('Email verification timed out.');
      }

    } catch (e) {
      throw e;
    }
  }

}
