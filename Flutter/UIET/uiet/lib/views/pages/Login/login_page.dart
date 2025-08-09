import 'package:flutter/material.dart';
import 'package:uiet/data/constants.dart';
import 'package:uiet/views/pages/Login/signup.dart';
import 'package:uiet/views/widgets/hero_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: KDecoration.bg1a,
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: EdgeInsets.fromLTRB(80, 10, 80, 0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                HeroWidget(),
                SizedBox(height: 17),
                FilledButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return Signup();
                        },
                      ),
                    );
                  },
                  child: Text("Sign Up"),
                ),
                Text("Already have signed ?", style: KTextStyle.h1),
                OutlinedButton(onPressed: () {}, child: Text("Login")),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
