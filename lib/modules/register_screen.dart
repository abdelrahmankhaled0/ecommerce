import 'package:ecommerce/modules/layout_screen/layout_screen.dart';
import 'package:ecommerce/modules/login_screen.dart';
import 'package:ecommerce/shared/components/components.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

TextEditingController personController = TextEditingController();
TextEditingController emailController = TextEditingController();
TextEditingController phoneNumberController = TextEditingController();
TextEditingController passwordController = TextEditingController();
TextEditingController confirmPasswordController = TextEditingController();
final formKey = GlobalKey<FormState>();
bool isPassword = true;
bool isConfirmPassword = true;

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 60),
                  child: Image(image: AssetImage('assets/images/login.jpg')),
                ),
                SizedBox(height: 40),
                defaultFormFiled(
                  controller: personController,
                  label: 'Enter Name',
                  keyboardType: TextInputType.name,
                  prefix: Icon(Icons.person),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter Your Name';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                defaultFormFiled(
                  controller: emailController,
                  label: 'Enter Email',
                  keyboardType: TextInputType.emailAddress,
                  prefix: Icon(Icons.email),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter Your Email ';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                defaultFormFiled(
                  controller: phoneNumberController,
                  label: 'Enter Phone Number',
                  keyboardType: TextInputType.phone,
                  prefix: Icon(Icons.phone),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter Your Phone Number ';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                defaultFormFiled(
                  isPassword: isPassword,
                  controller: passwordController,
                  label: 'Enter Password',
                  keyboardType: TextInputType.visiblePassword,
                  prefix: Icon(Icons.lock),
                  suffix: isPassword ? Icons.visibility : Icons.visibility_off,
                  suffixPressed: () {
                    setState(() {
                      isPassword = !isPassword;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter Your Password ';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                defaultFormFiled(
                  isPassword: isConfirmPassword,
                  controller: confirmPasswordController,
                  label: 'Confirm Password',
                  keyboardType: TextInputType.visiblePassword,
                  prefix: Icon(Icons.lock),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter Your Password ';
                    }
                    return null;
                  },
                  suffix:
                      isConfirmPassword
                          ? Icons.visibility
                          : Icons.visibility_off,
                  suffixPressed: () {
                    setState(() {
                      isConfirmPassword = !isConfirmPassword;
                    });
                  },
                ),
                SizedBox(height: 40),
                Container(
                  width: double.infinity,
                  height: 60,
                  decoration: BoxDecoration(),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                    ),
                    onPressed: () {
                      if(formKey.currentState!.validate()){
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                      }
                    },
                    child: Text(
                      'Create Account',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Already Have An Account?'),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LoginScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'Log In',
                        style: TextStyle(color: Colors.orange),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
