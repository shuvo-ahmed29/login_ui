import 'package:flutter/material.dart';
import 'package:login_ui/components/square_tile.dart';

import '../../components/my_button.dart';
import '../../components/my_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final userNameTEController = TextEditingController();
  final userPasswordTEController = TextEditingController();

  void singUserIn(){

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SingleChildScrollView(
        child: SafeArea(
          child: Center(
            child: Column(
              children: [
                const SizedBox(height: 50),
                Icon(Icons.lock, size: 100),
                const SizedBox(height: 50),
                Text(
                  'Welcome back you\'ve been missed!',
                  style: TextStyle(color: Colors.grey[700], fontSize: 16),
                ),
                const SizedBox(height: 20),
                MyTextField(
                  controller: userNameTEController,
                  obscureText: false,
                  hinText: 'Email',
                ),
                const SizedBox(height: 7),
                MyTextField(
                  controller: userPasswordTEController,
                  obscureText: true,
                  hinText: 'Password',
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'Forgot password?',
                        style: TextStyle(color: Colors.grey[500]),
                      ),


                    ],
                  ),
                ),
                const SizedBox(height: 14),

                MyButton(onTap: singUserIn,),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Row(
                    children: [
                      Expanded(child: Divider(thickness: 2,color: Colors.grey[400],),),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text('Or Continue With'),
                      ),
                      Expanded(child: Divider(thickness: 2,color: Colors.grey[400],),),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(child: SquareTile(imagePath: 'assets/images/google.png')),
                    const SizedBox(width: 7,),
                    Flexible(child: SquareTile(imagePath: 'assets/images/facebook1.png')),
                  ],

                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Not a member?'),
                    const SizedBox(width: 7,),
                    Text('Register now',style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold),)

                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
