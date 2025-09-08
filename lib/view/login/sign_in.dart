import 'package:bookstore/extension/color_extension.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../filter/round_button.dart';
import '../../filter/round_textfield.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final TextEditingController txtEmail = TextEditingController();
  final TextEditingController txtPassword = TextEditingController();
  bool isStay = false;
  bool loading = false;

  Future<void> _signIn() async {
    setState(() => loading = true);
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: txtEmail.text.trim(),
        password: txtPassword.text.trim(),
      );

      if (mounted) {
        Navigator.pushReplacementNamed(context, '/home');
      }
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.message ?? "Login failed")));
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios, color: TColor.primary),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Sign In",
              style: TextStyle(
                color: TColor.text,
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 15),
            RoundTextField(controller: txtEmail, hintText: "Email Address"),
            const SizedBox(height: 15),
            RoundTextField(
              controller: txtPassword,
              hintText: "Password",
              obscureText: true,
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    setState(() => isStay = !isStay);
                  },
                  icon: Icon(
                    isStay ? Icons.check_box : Icons.check_box_outline_blank,
                    color: isStay
                        ? TColor.primary
                        : TColor.subTitle.withOpacity(0.3),
                  ),
                ),
                Text(
                  "Stay Logged In",
                  style: TextStyle(
                    color: TColor.subTitle.withOpacity(0.3),
                    fontSize: 15,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            loading
                ? const Center(child: CircularProgressIndicator())
                : RoundLineButton(title: "Sign In", onPressed: _signIn),
          ],
        ),
      ),
    );
  }
}
