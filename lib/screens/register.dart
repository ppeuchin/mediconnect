import 'package:flutter/material.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Create account',
          style: TextStyle(
            fontWeight: FontWeight(600),
            fontSize: 20,
            color: Colors.white
          ),
        ),
        backgroundColor: Colors.teal[800],
        centerTitle: false,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_outlined, color: Colors.white,), 
          onPressed: () {
            Navigator.pushReplacementNamed(context, '/login');
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(18.0, 18, 18, 0),
        child: Form(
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
                        // TODO: ADD KEYBOARD INPUT TYPE - EMAIL and error stuff
                        // keyboardType: ,
                        onChanged: (value) {
                          setState(() {
                            //TODO : ADD ONCHANGED FUNCTION
                            // TODO: ADD GLOBALKEY FOR CERTAIN CHECKS WHEN FORM IS SUBMITTED
                          });
                        },
                      ),
                      SizedBox(height: 15,),
            ],
          ),
        ),
      ),
    );
  }
}