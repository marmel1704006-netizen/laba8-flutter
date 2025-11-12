import 'package:flutter/material.dart';
import 'signup_screen.dart';
import 'reset_password_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Екран Авторизації')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[

              const FlutterLogo(size: 80),
              const SizedBox(height: 40.0),


              TextFormField(
                decoration: const InputDecoration(labelText: 'Логін / Email'),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Будь ласка, введіть логін.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),

              TextFormField(
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Пароль'),
                validator: (value) {
                  if (value == null || value.length < 6) {
                    return 'Пароль має містити не менше 6 символів.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24.0),


              ElevatedButton(
                onPressed: () {

                  if (_formKey.currentState!.validate()) {

                    showDialog(
                      context: context,
                      builder: (BuildContext ctx) => const AlertDialog(
                        title: Text('Вхід'),
                        content: Text("Дані форми валідні. Запускаємо авторизацію."),
                      ),
                    );
                  }
                },
                child: const Text("УВІЙТИ"),
              ),
              const SizedBox(height: 16.0),


              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const SignupScreen()));
                    },
                    child: const Text("Реєстрація"),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const ResetPasswordScreen()));
                    },
                    child: const Text("Забули пароль?"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}