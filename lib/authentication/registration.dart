// import 'package:flutter/material.dart';
// import 'package:vastu/authentication/auth.dart';
// import 'package:vastu/color/appcolor.dart';
// import 'package:vastu/main_screen.dart';
// import 'package:vastu/widget/loading.dart';
// import 'package:vastu/widget/toast.dart';

// class Registration extends StatefulWidget {
//   const Registration({super.key});

//   @override
//   State<Registration> createState() => _RegistrationState();
// }

// class _RegistrationState extends State<Registration> {
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final TextEditingController confirmPasswordController =
//       TextEditingController();
//   final TextEditingController phoneController = TextEditingController();

//   bool issigning = false;
//   bool isselected = true;
//   bool isselected2 = true;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         color: Colors.white,
//         width: double.infinity,
//         height: double.infinity,

//         child: Center(child: loginForm()),
//       ),
//     );
//   }

//   Widget loginForm() {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 80),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Image.asset('assets/logo.png', height: 70),
//           SizedBox(height: 35),
//           Text(
//             'Create Account',
//             style: TextStyle(
//               color: mainColor,
//               fontSize: 25,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           Container(
//             width: 150,
//             height: 5,
//             margin: EdgeInsets.only(top: 4, bottom: 30),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(5),
//               color: mainColor,
//             ),
//           ),

//           SizedBox(height: 25),
//           Card(
//             color: Colors.white,
//             shadowColor: Colors.white,
//             child: TextField(
//               controller: emailController,
//               cursorColor: mainColor,
//               decoration: InputDecoration(
//                 labelText: 'Email',
//                 labelStyle: TextStyle(color: mainColor),
//                 enabledBorder: OutlineInputBorder(
//                   borderSide: BorderSide(color: mainColor, width: 1.2),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderSide: BorderSide(color: mainColor, width: 1.2),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 prefixIcon: Icon(Icons.email, color: mainColor),
//               ),
//             ),
//           ),
//           SizedBox(height: 20),
//           Card(
//             color: Colors.white,
//             shadowColor: Colors.white,
//             child: TextField(
//               controller: phoneController,
//               cursorColor: mainColor,
//               decoration: InputDecoration(
//                 labelText: 'Phone no.',
//                 labelStyle: TextStyle(color: mainColor),
//                 enabledBorder: OutlineInputBorder(
//                   borderSide: BorderSide(color: mainColor, width: 1.2),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderSide: BorderSide(color: mainColor, width: 1.2),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 prefixIcon: Icon(Icons.call, color: mainColor),
//               ),
//             ),
//           ),
//           SizedBox(height: 20),
//           Card(
//             color: Colors.white,
//             shadowColor: Colors.white,
//             child: TextField(
//               controller: passwordController,
//               obscureText: isselected,
//               cursorColor: mainColor,
//               decoration: InputDecoration(
//                 labelText: 'Password',
//                 labelStyle: TextStyle(color: mainColor),
//                 enabledBorder: OutlineInputBorder(
//                   borderSide: BorderSide(color: mainColor, width: 1.2),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderSide: BorderSide(color: mainColor, width: 1.2),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 prefixIcon: Icon(Icons.key, color: mainColor),
//                 suffixIcon: IconButton(
//                   icon: Icon(
//                     isselected ? Icons.visibility_off : Icons.visibility,
//                     color: mainColor,
//                   ),
//                   onPressed: () => setState(() => isselected = !isselected),
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(height: 20),
//           Card(
//             color: Colors.white,
//             shadowColor: Colors.white,
//             child: TextField(
//               controller: confirmPasswordController,
//               obscureText: isselected,
//               cursorColor: mainColor,
//               decoration: InputDecoration(
//                 labelText: 'Confirm Password',
//                 labelStyle: TextStyle(color: mainColor),
//                 enabledBorder: OutlineInputBorder(
//                   borderSide: BorderSide(color: mainColor, width: 1.2),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderSide: BorderSide(color: mainColor, width: 1.2),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 prefixIcon: Icon(Icons.key, color: mainColor),
//                 suffixIcon: IconButton(
//                   icon: Icon(
//                     isselected2 ? Icons.visibility_off : Icons.visibility,
//                     color: mainColor,
//                   ),
//                   onPressed: () => setState(() => isselected = !isselected),
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(height: 50),
//           SizedBox(
//             width: double.infinity,
//             height: 50,
//             child: Padding(
//               padding: const EdgeInsets.only(left: 10, right: 10),
//               child: ElevatedButton(
//                 onPressed: () async {
//                   final email = emailController.text.trim();
//                   final phone = phoneController.text.trim();
//                   final password = passwordController.text.trim();
//                   final confirmPassword = confirmPasswordController.text.trim();

//                   if (email.isEmpty ||
//                       phone.isEmpty ||
//                       password.isEmpty ||
//                       confirmPassword.isEmpty) {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(content: Text('Please fill all fields')),
//                     );
//                     return;
//                   }

//                   if (password != confirmPassword) {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(content: Text('Passwords do not match')),
//                     );
//                     return;
//                   }

//                   setState(() => issigning = true);

//                   final result = await AuthService().registerWithEmailPassword(
//                     email: email,
//                     password: password,
//                   );

//                   setState(() => issigning = false);

//                   if (result == null) {
//                     showToast(message: 'Registration successfull');
//                     Navigator.pushAndRemoveUntil(
//                       context,
//                       MaterialPageRoute(builder: (context) => MainScreen()),
//                       (route) => false, // remove all previous routes
//                     );
//                     // or navigate to home
//                   } else {
//                     ScaffoldMessenger.of(
//                       context,
//                     ).showSnackBar(SnackBar(content: Text(result)));
//                   }
//                 },

//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: mainColor,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//                 child: issigning
//                     ? CustomLoader(color: Colors.white)
//                     : Text(
//                         'REGISTER',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 18,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
