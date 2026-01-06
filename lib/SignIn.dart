import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/DashBoard.dart';
import 'package:flutter_application_1/SignUp.dart';
import 'package:flutter_application_1/model.dart/usermodel.dart';
import 'package:flutter_application_1/static_data.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  var height, width;
  @override
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passowordcontroller = TextEditingController();
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Container(
        height: height,
        width: width,
        child: Column(
          children: [
            Container(
              height: height * 0.2,
              width: width,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Text(
                  "Welcome Back",
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            Container(
              height: height * 0.03,
              width: width,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Text(
                  "Enter your credential to login",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: Color.fromARGB(255, 165, 164, 164),
                  ),
                ),
              ),
            ),
            SizedBox(height: height * 0.1),
            Container(
              height: height * 0.26,
              width: width * 0.9,
              child: Column(
                children: [
                  TextFormField(
                    controller: emailcontroller,
                    cursorColor: Colors.black,
                    decoration: InputDecoration(
                      hintStyle: TextStyle(color: Colors.black),
                      hintText: "Email",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      filled: true,
                      suffixIcon: const Icon(Icons.email, color: Colors.black),
                    ),
                    obscureText: false,
                  ),
                  SizedBox(height: height * 0.02),
                  TextFormField(
                    controller: passowordcontroller,
                    cursorColor: Colors.black,
                    decoration: InputDecoration(
                      hintStyle: TextStyle(color: Colors.black),
                      hintText: "Password",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      filled: true,
                      suffixIcon: const Icon(
                        Icons.remove_red_eye_rounded,
                        color: Colors.black,
                      ),
                    ),
                    obscureText: false,
                  ),
                  SizedBox(height: height * 0.02),
                  InkWell(
                    onTap: () async {
                      QuerySnapshot snapshot = await FirebaseFirestore.instance
                          .collection("users")
                          .where("email", isEqualTo: emailcontroller.text)
                          .where(
                            "password",
                            isEqualTo: passowordcontroller.text,
                          )
                          .get();
                      if (snapshot.docs.isEmpty) {
                        print("email or password is incorrect");
                      } else {
                        UserModel model = UserModel.fromMap(
                          snapshot.docs[0].data() as Map<String, dynamic>,
                        );
                        StaticData.model = model;
                        print(model);
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => DashBoard()),
                        );
                      }
                    },
                    child: Container(
                      height: height * 0.07,
                      width: width * 0.9,
                      decoration: BoxDecoration(
                        color: Colors.purple,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          "Login",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.1),
            Container(
              child: Text(
                "Forgot Password?",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.blue,
                ),
              ),
            ),
            SizedBox(height: height * 0.2),
            Container(
              child: Row(
                children: [
                  SizedBox(width: width * 0.25),
                  Container(
                    child: Text(
                      "Don't have an account?",
                      style: TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  ),

                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: ((context) => SignUp())),
                      );
                    },
                    child: Text(
                      "Signup",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.purple,
                      ),
                    ),
                  ),
                  // InkWell(
                  //   onTap: () {
                  //     Navigator.push(
                  //         context,
                  //         MaterialPageRoute(
                  //           builder: (context) => SignUp(),
                  //         ));
                  //   },
                  //   child: Container(
                  //     child: Text(
                  //       "Sign Up",
                  //       style: TextStyle(
                  //           fontWeight: FontWeight.bold,
                  //           fontSize: 16,
                  //           color: Colors.purple),
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
