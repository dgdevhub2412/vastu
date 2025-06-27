
// import 'package:firebase_auth/firebase_auth.dart';

// class AuthService {
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   /// Register user with email and password
//   Future<String?> registerWithEmailPassword({
//     required String email,
//     required String password,
//   }) async {
//     try {
//       await _auth.createUserWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//       return null; // success
//     } on FirebaseAuthException catch (e) {
//       return _getErrorMessage(e);
//     } catch (e) {
//       return 'Something went wrong';
//     }
//   }

//   /// Login user with email and password
//   Future<String?> loginWithEmailPassword({
//     required String email,
//     required String password,
//   }) async {
//     try {
//       await _auth.signInWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//       return null; // success
//     } on FirebaseAuthException catch (e) {
//       return _getErrorMessage(e);
//     } catch (e) {
//       return 'Something went wrong';
//     }
//   }

//   /// Logout user
//   Future<void> signOut() async {
//     await _auth.signOut();
//   }

//   /// Get current user
//   User? get currentUser => _auth.currentUser;

//   /// Handle Firebase error messages
//   String _getErrorMessage(FirebaseAuthException e) {
//     switch (e.code) {
//       case 'invalid-email':
//         return 'The email address is badly formatted.';
//       case 'user-disabled':
//         return 'This user has been disabled.';
//       case 'user-not-found':
//         return 'No user found for that email.';
//       case 'wrong-password':
//         return 'Wrong password provided.';
//       case 'email-already-in-use':
//         return 'This email is already in use.';
//       case 'weak-password':
//         return 'Password should be at least 6 characters.';
//       default:
//         return 'Authentication error: ${e.message}';
//     }
//   }
// }
