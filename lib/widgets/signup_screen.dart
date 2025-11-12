import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Екран Реєстрації')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),

        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[

              TextFormField(
                decoration: const InputDecoration(labelText: 'Ім\'я користувача'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Будь ласка, введіть ваше ім\'я.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),


              TextFormField(
                decoration: const InputDecoration(labelText: 'Логін (Email)'),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty || !value.contains('@')) {
                    return 'Будь ласка, введіть коректний email.';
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

                    Navigator.pop(context);
                  }
                },
                child: const Text("ЗАРЕЄСТРУВАТИСЯ"),
              ),
              const SizedBox(height: 8.0),


              TextButton(
                onPressed: () {

                  Navigator.pop(context);
                },
                child: const Text("Повернутися до входу"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}