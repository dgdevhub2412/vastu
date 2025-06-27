// import 'package:flutter/material.dart';
// import 'package:vastu/authentication/auth.dart';

// import 'package:vastu/authentication/registration.dart';
// import 'package:vastu/color/appcolor.dart';
// import 'package:vastu/main_screen.dart';
// import 'package:vastu/widget/loading.dart';
// import 'package:vastu/widget/toast.dart';

// class Login extends StatefulWidget {
//   const Login({super.key});

//   @override
//   State<Login> createState() => _LoginState();
// }

// class _LoginState extends State<Login> {
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();

//   bool issigning = false;
//   bool isselected = true;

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
//           SizedBox(height: 40),
//           Text(
//             'Login',
//             style: TextStyle(
//               color: mainColor,
//               fontSize: 28,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           Container(
//             width: 70,
//             height: 5,
//             margin: EdgeInsets.only(top: 4, bottom: 30),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(5),
//               color: mainColor,
//             ),
//           ),

//           SizedBox(height: 30),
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
//           SizedBox(height: 50),
//           SizedBox(
//             width: double.infinity,
//             height: 50,
//             child: Padding(
//               padding: const EdgeInsets.only(left: 10, right: 10),
//               child: ElevatedButton(
//                 onPressed: () async {
//                   setState(() => issigning = true);

//                   final String email = emailController.text.trim();
//                   final String password = passwordController.text.trim();

//                   if (email.isEmpty || password.isEmpty) {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(
//                         content: Text('Please enter both email and password'),
//                       ),
//                     );
//                     setState(() => issigning = false);
//                     return;
//                   }

//                   final authService = AuthService();
//                   final error = await authService.loginWithEmailPassword(
//                     email: email,
//                     password: password,
//                   );

//                   setState(() => issigning = false);

//                   if (error == null) {
//                     showToast(message: 'Login successfull');
//                     Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>MainScreen()));
//                   } else {
//                     ScaffoldMessenger.of(
//                       context,
//                     ).showSnackBar(SnackBar(content: Text(error)));
//                   }
//                 },

//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: mainColor,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//                 child:issigning? 
//                 CustomLoader(color: Colors.white) : Text(
//                   'LOG IN',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 18,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//             ),
//           ),

//           Column(
//             children: [
//               SizedBox(height: 30),
//               Row(
//                 children: [
//                   Expanded(child: Divider(color: Colors.black54)),
//                   Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 10),
//                     child: Text(
//                       'OR',
//                       style: TextStyle(
//                         color: mainColor,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                   Expanded(child: Divider(color: Colors.black54)),
//                 ],
//               ),
//               SizedBox(height: 30),
//               SizedBox(
//                 width: double.infinity,
//                 height: 50,
//                 child: Padding(
//                   padding: const EdgeInsets.only(left: 10, right: 10),
//                   child: ElevatedButton(
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => Registration()),
//                       );
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: mainColor,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                     ),
//                     child: Text(
//                       'REGISTER',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 18,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
