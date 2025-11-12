import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Відновлення Паролю')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),

        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const SizedBox(height: 30),
              const Text(
                'Введіть ваш логін або E-mail для отримання інструкцій щодо скидання паролю.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 30),


              TextFormField(
                decoration: const InputDecoration(labelText: 'Логін / E-mail'),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty || !value.contains('@')) {
                    return 'Будь ласка, введіть коректний email.';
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
                      builder: (ctx) => AlertDialog(
                        title: const Text('Успіх'),
                        content: const Text('Інструкції для відновлення паролю надіслано на вашу пошту.'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(ctx).pop(),
                            child: const Text('OK'),
                          ),
                        ],
                      ),
                    );
                  }
                },
                child: const Text("СКИНУТИ ПАРОЛЬ"),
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