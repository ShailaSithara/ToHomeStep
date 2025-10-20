// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:google_sign_in/google_sign_in.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:homestep/auth/login_screen.dart';
// import 'package:homestep/auth/register_screen.dart';
// import 'package:homestep/home/home_page.dart';

// class GoogleSignInPage extends StatefulWidget {
//   const GoogleSignInPage({Key? key}) : super(key: key);

//   @override
//   State<GoogleSignInPage> createState() => _GoogleSignInPageState();
// }

// class _GoogleSignInPageState extends State<GoogleSignInPage>
//     with SingleTickerProviderStateMixin {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//   final GoogleSignIn _googleSignIn = GoogleSignIn();
  
//   bool _isLoading = false;
//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;

//   @override
//   void initState() {
//     super.initState();
    
//     _animationController = AnimationController(
//       duration: const Duration(milliseconds: 1500),
//       vsync: this,
//     );

//     _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
//     );

//     _slideAnimation = Tween<Offset>(
//       begin: const Offset(0, 0.3),
//       end: Offset.zero,
//     ).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
//     );

//     _animationController.forward();
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }

//   void _showError(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: Colors.red,
//         behavior: SnackBarBehavior.floating,
//       ),
//     );
//   }

//   void _showSuccess(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: const Color(0xFF2D5F5D),
//         behavior: SnackBarBehavior.floating,
//       ),
//     );
//   }

//   // Save user data to Firestore
//   Future<void> _saveUserData(User user) async {
//     try {
//       // Check if user already exists
//       final docSnapshot = await _firestore.collection('users').doc(user.uid).get();
      
//       if (!docSnapshot.exists) {
//         // New user, create document
//         await _firestore.collection('users').doc(user.uid).set({
//           'uid': user.uid,
//           'name': user.displayName ?? '',
//           'email': user.email ?? '',
//           'phone': user.phoneNumber ?? '',
//           'createdAt': FieldValue.serverTimestamp(),
//           'profileImage': user.photoURL ?? '',
//           'provider': 'google',
//         });
//       } else {
//         // Existing user, update last login
//         await _firestore.collection('users').doc(user.uid).update({
//           'lastLogin': FieldValue.serverTimestamp(),
//         });
//       }
//     } catch (e) {
//       print('Error saving user data: $e');
//     }
//   }

//   // Sign in with Google
//   Future<void> _signInWithGoogle() async {
//     setState(() => _isLoading = true);

//     try {
//       // Trigger the Google Sign-In flow
//       final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      
//       if (googleUser == null) {
//         // User canceled the sign-in
//         setState(() => _isLoading = false);
//         return;
//       }

//       // Obtain the auth details from the request
//       final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

//       // Create a new credential
//       final credential = GoogleAuthProvider.credential(
//         accessToken: googleAuth.accessToken,
//         idToken: googleAuth.idToken,
//       );

//       // Sign in to Firebase with the Google credentials
//       final UserCredential userCredential = await _auth.signInWithCredential(credential);
      
//       if (userCredential.user != null) {
//         // Save user data to Firestore
//         await _saveUserData(userCredential.user!);

//         _showSuccess('Welcome to ToHomeStep!');
        
//         // Navigate to home screen
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const HomeScreen()),
//         );
//       }
//     } on FirebaseAuthException catch (e) {
//       String message = 'Sign in failed';
      
//       switch (e.code) {
//         case 'account-exists-with-different-credential':
//           message = 'An account already exists with this email';
//           break;
//         case 'invalid-credential':
//           message = 'Invalid credentials';
//           break;
//         case 'operation-not-allowed':
//           message = 'Google sign-in is not enabled';
//           break;
//         case 'user-disabled':
//           message = 'This account has been disabled';
//           break;
//         case 'user-not-found':
//           message = 'No user found';
//           break;
//         default:
//           message = e.message ?? 'Sign in failed';
//       }
      
//       _showError(message);
//     } catch (e) {
//       _showError('An unexpected error occurred');
//       print('Google Sign-In Error: $e');
//     } finally {
//       setState(() => _isLoading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               const Color(0xFFF8FAFC),
//               const Color(0xFFFFF7ED),
//               const Color(0xFFF1F5F9),
//               const Color(0xFFFEF3C7),
//             ],
//             stops: const [0.0, 0.4, 0.7, 1.0],
//           ),
//         ),
//         child: SafeArea(
//           child: FadeTransition(
//             opacity: _fadeAnimation,
//             child: SlideTransition(
//               position: _slideAnimation,
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.all(24),
//                 child: Column(
//                   children: [
//                     const SizedBox(height: 60),
                    
//                     // Logo
//                     Container(
//                       width: 120,
//                       height: 120,
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(30),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.1),
//                             blurRadius: 30,
//                             spreadRadius: 5,
//                           ),
//                         ],
//                       ),
//                       padding: const EdgeInsets.all(24),
//                       child: Image.asset(
//                         'assets/images/logo.png',
//                         fit: BoxFit.contain,
//                       ),
//                     ),
//                     const SizedBox(height: 32),
                    
//                     // App Name
//                     RichText(
//                       text: const TextSpan(
//                         children: [
//                           TextSpan(
//                             text: 'ToHome',
//                             style: TextStyle(
//                               fontSize: 36,
//                               fontWeight: FontWeight.bold,
//                               color: Color(0xFF1E4D4A),
//                             ),
//                           ),
//                           TextSpan(
//                             text: 'Step',
//                             style: TextStyle(
//                               fontSize: 36,
//                               fontWeight: FontWeight.bold,
//                               color: Color(0xFFD97136),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 12),
                    
//                     // Tagline
//                     const Text(
//                       'Your doorstep shopping companion',
//                       style: TextStyle(
//                         fontSize: 16,
//                         color: Color(0xFF64748B),
//                         letterSpacing: 0.5,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                     const SizedBox(height: 60),
                    
//                     // Welcome Text
//                     const Text(
//                       'Welcome!',
//                       style: TextStyle(
//                         fontSize: 32,
//                         fontWeight: FontWeight.bold,
//                         color: Color(0xFF1E4D4A),
//                       ),
//                     ),
//                     const SizedBox(height: 12),
//                     const Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 32),
//                       child: Text(
//                         'Sign in to continue shopping and get exclusive deals',
//                         style: TextStyle(
//                           fontSize: 16,
//                           color: Color(0xFF64748B),
//                           height: 1.5,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                     ),
//                     const SizedBox(height: 50),
                    
//                     // Google Sign In Button
//                     Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(16),
//                         boxShadow: [
//                           BoxShadow(
//                             color: const Color(0xFF2D5F5D).withOpacity(0.2),
//                             blurRadius: 20,
//                             offset: const Offset(0, 10),
//                           ),
//                         ],
//                       ),
//                       child: SizedBox(
//                         width: double.infinity,
//                         height: 64,
//                         child: ElevatedButton(
//                           onPressed: _isLoading ? null : _signInWithGoogle,
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.white,
//                             foregroundColor: const Color(0xFF1E4D4A),
//                             elevation: 0,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(16),
//                               side: BorderSide(
//                                 color: Colors.grey.shade200,
//                                 width: 1,
//                               ),
//                             ),
//                           ),
//                           child: _isLoading
//                               ? const SizedBox(
//                                   width: 24,
//                                   height: 24,
//                                   child: CircularProgressIndicator(
//                                     strokeWidth: 2,
//                                     color: Color(0xFF2D5F5D),
//                                   ),
//                                 )
//                               : Row(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     Container(
//                                       width: 32,
//                                       height: 32,
//                                       decoration: BoxDecoration(
//                                         color: Colors.white,
//                                         borderRadius: BorderRadius.circular(8),
//                                       ),
//                                       child: ClipRRect(
//                                         borderRadius: BorderRadius.circular(8),
//                                         child: Image.network(
//                                           'https://www.google.com/favicon.ico',
//                                           width: 24,
//                                           height: 24,
//                                           errorBuilder: (context, error, stackTrace) {
//                                             return const Icon(
//                                               Icons.g_mobiledata,
//                                               size: 32,
//                                               color: Colors.red,
//                                             );
//                                           },
//                                         ),
//                                       ),
//                                     ),
//                                     const SizedBox(width: 16),
//                                     const Text(
//                                       'Continue with Google',
//                                       style: TextStyle(
//                                         fontSize: 18,
//                                         fontWeight: FontWeight.w600,
//                                         letterSpacing: 0.5,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 40),
                    
//                     // Divider
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Divider(
//                             color: Colors.grey.shade300,
//                             thickness: 1,
//                           ),
//                         ),
//                         const Padding(
//                           padding: EdgeInsets.symmetric(horizontal: 16),
//                           child: Text(
//                             'OR',
//                             style: TextStyle(
//                               fontSize: 14,
//                               color: Color(0xFF64748B),
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                         Expanded(
//                           child: Divider(
//                             color: Colors.grey.shade300,
//                             thickness: 1,
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 40),
                    
//                     // Email Sign In Button
//                     SizedBox(
//                       width: double.infinity,
//                       height: 56,
//                       child: OutlinedButton.icon(
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) => const LoginScreen(),
//                             ),
//                           );
//                         },
//                         style: OutlinedButton.styleFrom(
//                           foregroundColor: const Color(0xFF2D5F5D),
//                           side: const BorderSide(
//                             color: Color(0xFF2D5F5D),
//                             width: 2,
//                           ),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                         ),
//                         icon: const Icon(Icons.email_outlined, size: 24),
//                         label: const Text(
//                           'Sign in with Email',
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 16),
                    
//                     // Phone Sign In Button
//                     SizedBox(
//                       width: double.infinity,
//                       height: 56,
//                       child: OutlinedButton.icon(
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) => const LoginScreen(),
//                             ),
//                           );
//                         },
//                         style: OutlinedButton.styleFrom(
//                           foregroundColor: const Color(0xFFD97136),
//                           side: const BorderSide(
//                             color: Color(0xFFD97136),
//                             width: 2,
//                           ),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                         ),
//                         icon: const Icon(Icons.phone_outlined, size: 24),
//                         label: const Text(
//                           'Sign in with Phone',
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 50),
                    
//                     // Sign Up Link
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         const Text(
//                           "Don't have an account? ",
//                           style: TextStyle(
//                             fontSize: 15,
//                             color: Color(0xFF64748B),
//                           ),
//                         ),
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => const RegisterScreen(),
//                               ),
//                             );
//                           },
//                           child: const Text(
//                             'Sign Up',
//                             style: TextStyle(
//                               fontSize: 15,
//                               color: Color(0xFFD97136),
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 30),
                    
//                     // Features
//                     Container(
//                       padding: const EdgeInsets.all(24),
//                       decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(0.7),
//                         borderRadius: BorderRadius.circular(20),
//                         border: Border.all(
//                           color: Colors.grey.shade200,
//                         ),
//                       ),
//                       child: Column(
//                         children: [
//                           _buildFeatureItem(
//                             Icons.local_shipping_outlined,
//                             'Free Delivery',
//                             'On orders above ₹499',
//                           ),
//                           const SizedBox(height: 16),
//                           _buildFeatureItem(
//                             Icons.verified_user_outlined,
//                             'Secure Shopping',
//                             '100% secure payment',
//                           ),
//                           const SizedBox(height: 16),
//                           _buildFeatureItem(
//                             Icons.support_agent_outlined,
//                             '24/7 Support',
//                             'Dedicated customer care',
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 40),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildFeatureItem(IconData icon, String title, String subtitle) {
//     return Row(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(12),
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 const Color(0xFF2D5F5D).withOpacity(0.1),
//                 const Color(0xFFD97136).withOpacity(0.1),
//               ],
//             ),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Icon(
//             icon,
//             color: const Color(0xFF2D5F5D),
//             size: 28,
//           ),
//         ),
//         const SizedBox(width: 16),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: Color(0xFF1E4D4A),
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 subtitle,
//                 style: const TextStyle(
//                   fontSize: 14,
//                   color: Color(0xFF64748B),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }