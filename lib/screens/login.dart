import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final _formGlobalKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/icons/stethoscope.svg',
              color: Colors.teal[900],
              width: 60,
              height: 60,
            ),
            SizedBox(height: 10,),
            Text(
              'Welcome back',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight(800),
                color: Colors.teal[900],
              ),
            ),
            Text(
              'Sign in to consult a doctor',
              style: TextStyle(
                color: Colors.grey[700],
                fontSize: 18
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18.0, 18, 18, 0),
              child: Form(
                key: _formGlobalKey,
                child: Column(
                children: [
                  TextFormField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      label: Text('Email'),
                      prefixIcon: Icon(Icons.email_outlined),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15)
                      ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    onChanged: (value) {
                      setState(() {
                        //TODO : ADD ONCHANGED FUNCTION
                        // TODO: ADD GLOBALKEY FOR CERTAIN CHECKS WHEN FORM IS SUBMITTED
                      });
                    },
                    validator: (value){
                      // function to be called to validate the field when the form is being submitted
                      if(value!.isEmpty){
                        return "Email is required";
                      } else {
                        // check if the email format is valid and all
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15,),
                  TextFormField(
                    controller: _passwordController,
                    decoration: InputDecoration(
                      label: Text('Password'),
                      prefixIcon: Icon(Icons.lock_outline_rounded),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15)
                      ),
                      suffixIcon: Icon(Icons.remove_red_eye_outlined)
                    ),
                    obscureText: true,
                  ),
                  SizedBox(height: 25,),
                  Row(
                    children: [
                      Expanded(
                        child: TextButton(
                          style: ButtonStyle(
                            shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(15))),
                            padding: WidgetStatePropertyAll(EdgeInsetsGeometry.all(14)),
                            backgroundColor: WidgetStatePropertyAll(Colors.teal[900]),
                            foregroundColor: WidgetStatePropertyAll(Colors.white)
                          ),
                          onPressed: (){
                            // function for when the login button is pressed
                            _formGlobalKey.currentState!.validate();
                          }, 
                          child: Text(
                            'Login',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight(600)
                            ),
                          )
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15,),
                  Text('Don\'t have an account?'),
                  // SizedBox(height: 8,),
                  TextButton(
                    child: Text(
                      'Register',
                      style: TextStyle(
                        color: Colors.teal[900],
                        fontWeight: FontWeight(700),
                        fontSize: 16
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/register');
                    },
                  )
                ],
                )
              ),
            )
          ],
        ),
      ),
    );
  }
}