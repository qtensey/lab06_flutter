import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reset Password")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Enter your login or email to reset password",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),

              // Поле для Email/Login
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Email / Login',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              // Кнопка Скинути пароль
              ElevatedButton(
                onPressed: () => {
                  showDialog(
                    context: context,
                    builder: (BuildContext ctx) {
                      return const AlertDialog(
                        title: Text('Message'),
                        content: Text("Reset password logic here"),
                      );
                    },
                  )
                },
                child: const Text("Reset"),
              ),
              const SizedBox(height: 10),

              // Кнопка повернення
              OutlinedButton(
                onPressed: () => {
                  Navigator.pop(context)
                },
                child: const Text("Back"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}