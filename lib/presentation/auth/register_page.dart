import 'package:flutter/material.dart';
import 'package:ecommerce/presentation/shared/scale.dart';
import 'package:ecommerce/presentation/shared/ui_constants.dart';
import 'package:provider/provider.dart';

import 'package:ecommerce/providers/auth_provider.dart';
import 'package:ecommerce/presentation/home/home_page.dart';
import 'package:ecommerce/presentation/shared/ui_helpers.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscure = true;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final s = calcScale(c);

        return Scale(
          s: s,
          child: Builder(
            builder: (innerContext) {
              return Scaffold(
                backgroundColor: kScaffoldBg,
                body: SafeArea(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: dp(innerContext, 20),
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: dp(innerContext, 20)),

                          // Back Button
                          GestureDetector(
                            onTap: () {
                              if (Navigator.of(innerContext).canPop()) {
                                Navigator.of(innerContext).pop();
                              }
                            },
                            child: Container(
                              width: dp(innerContext, 44),
                              height: dp(innerContext, 44),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                    BorderRadius.circular(dp(innerContext, 40)),
                              ),
                              child: Icon(
                                Icons.arrow_back_ios_new,
                                color: kTextPrimary,
                                size: dp(innerContext, 20),
                              ),
                            ),
                          ),

                          SizedBox(height: dp(innerContext, 40)),

                          Center(
                            child: Text(
                              "Create Account",
                              style: inter(
                                innerContext,
                                28,
                                w: FontWeight.w500,
                                color: kTextPrimary,
                                h: 1.3,
                              ),
                            ),
                          ),
                          SizedBox(height: dp(innerContext, 8)),
                          Center(
                            child: Text(
                              "Let’s Create Account Together",
                              textAlign: TextAlign.center,
                              style: inter(
                                innerContext,
                                16,
                                w: FontWeight.w400,
                                color: kTextMuted,
                                h: 1.5,
                              ),
                            ),
                          ),

                          SizedBox(height: dp(innerContext, 50)),

                          // NAME LABEL
                          Text(
                            "Your Name",
                            style: inter(
                              innerContext,
                              16,
                              w: FontWeight.w500,
                              color: kTextPrimary,
                            ),
                          ),
                          SizedBox(height: dp(innerContext, 8)),

                          // NAME FIELD
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: dp(innerContext, 18),
                            ),
                            height: dp(innerContext, 50),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius:
                                  BorderRadius.circular(dp(innerContext, 50)),
                            ),
                            child: Center(
                              child: TextFormField(
                                controller: nameController,
                                cursorColor: kTextPrimary,
                                style: inter(
                                  innerContext,
                                  14,
                                  color: kTextPrimary,
                                  w: FontWeight.w400,
                                ),
                                decoration: const InputDecoration(
                                  hintText: "Username",
                                  border: InputBorder.none,
                                ),
                                validator: (v) {
                                  if (v == null || v.trim().isEmpty) {
                                    return "Name is required";
                                  }
                                  if (v.trim().length < 3) {
                                    return "Name must be at least 3 characters";
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ),

                          SizedBox(height: dp(innerContext, 25)),

                          // EMAIL LABEL
                          Text(
                            "Email Address",
                            style: inter(
                              innerContext,
                              16,
                              w: FontWeight.w500,
                              color: kTextPrimary,
                            ),
                          ),
                          SizedBox(height: dp(innerContext, 8)),

                          // EMAIL FIELD
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: dp(innerContext, 18),
                            ),
                            height: dp(innerContext, 50),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius:
                                  BorderRadius.circular(dp(innerContext, 50)),
                            ),
                            child: Center(
                              child: TextFormField(
                                controller: emailController,
                                cursorColor: kTextPrimary,
                                style: inter(
                                  innerContext,
                                  14,
                                  color: kTextPrimary,
                                  w: FontWeight.w400,
                                ),
                                decoration: const InputDecoration(
                                  hintText: "Email",
                                  border: InputBorder.none,
                                ),
                                keyboardType: TextInputType.emailAddress,
                                validator: (v) {
                                  if (v == null || v.trim().isEmpty) {
                                    return "Email is required";
                                  }
                                  final emailRegex =
                                      RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
                                  if (!emailRegex.hasMatch(v.trim())) {
                                    return "Invalid email format";
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ),

                          SizedBox(height: dp(innerContext, 25)),

                          // PASSWORD LABEL
                          Text(
                            "Password",
                            style: inter(
                              innerContext,
                              16,
                              w: FontWeight.w500,
                              color: kTextPrimary,
                            ),
                          ),
                          SizedBox(height: dp(innerContext, 8)),

                          // PASSWORD FIELD
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: dp(innerContext, 18),
                            ),
                            height: dp(innerContext, 50),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius:
                                  BorderRadius.circular(dp(innerContext, 50)),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: passwordController,
                                    obscureText: obscure,
                                    cursorColor: kTextPrimary,
                                    style: inter(
                                      innerContext,
                                      16,
                                      w: FontWeight.w400,
                                      color: kTextPrimary,
                                    ),
                                    decoration: const InputDecoration(
                                      hintText: "Password",
                                      border: InputBorder.none,
                                    ),
                                    validator: (v) {
                                      if (v == null || v.isEmpty) {
                                        return "Password is required";
                                      }
                                      if (v.length < 6) {
                                        return "Password must be at least 6 characters";
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () =>
                                      setState(() => obscure = !obscure),
                                  child: Icon(
                                    obscure
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    color: kTextMuted,
                                    size: dp(innerContext, 22),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: dp(innerContext, 40)),

                          // SIGN UP BUTTON
                          GestureDetector(
                            onTap: () async {
                              if (!_formKey.currentState!.validate()) return;

                              final auth = Provider.of<AuthProvider>(
                                innerContext,
                                listen: false,
                              );

                              final name = nameController.text.trim();
                              final email = emailController.text.trim();
                              final pass = passwordController.text.trim();

                              final error =
                                  await auth.signUp(name, email, pass);

                              if (!mounted) return;

                              if (error == null) {
                                Navigator.of(innerContext).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (_) => const HomePage(),
                                  ),
                                );
                              } else {
                                await showErrorDialog(innerContext, error);
                              }
                            },
                            child: Container(
                              height: dp(innerContext, 54),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: kPrimary,
                                borderRadius:
                                    BorderRadius.circular(dp(innerContext, 50)),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                "Sign Up",
                                style: inter(
                                  innerContext,
                                  18,
                                  w: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: dp(innerContext, 80)),

                          // BOTTOM TEXT
                          Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Already Have An Account?",
                                  style: inter(
                                    innerContext,
                                    12,
                                    w: FontWeight.w400,
                                    color: kTextMuted,
                                  ),
                                ),
                                SizedBox(width: dp(innerContext, 4)),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.of(innerContext).pop();
                                  },
                                  child: Text(
                                    "Sign In",
                                    style: inter(
                                      innerContext,
                                      12,
                                      w: FontWeight.w500,
                                      color: kTextPrimary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: dp(innerContext, 40)),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
