// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:google_sign_in/google_sign_in.dart';

// class GoogleSignInTest extends StatelessWidget {
//   final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email']);
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   Future<void> _testGoogleSignIn(BuildContext context) async {
//     try {
//       // Sign in
//       final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      
//       if (googleUser == null) return;

//       // Get auth details
//       final GoogleSignInAuthentication googleAuth = 
//           await googleUser.authentication;

//       // Create credential
//       final credential = GoogleAuthProvider.credential(
//         accessToken: googleAuth.accessToken,
//         idToken: googleAuth.idToken,
//       );

//       // Sign in to Firebase
//       final userCredential = await _auth.signInWithCredential(credential);

//       // Success!
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Signed in as ${userCredential.user?.email}'),
//           backgroundColor: Colors.green,
//         ),
//       );
//     } catch (e) {
//       // Error
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Error: $e'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Google Sign-In Test')),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () => _testGoogleSignIn(context),
//           child: Text('Test Google Sign-In'),
//         ),
//       ),
//     );
//   }
// }