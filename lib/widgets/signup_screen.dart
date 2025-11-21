import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registration")), // Опціонально
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Image(
                image: NetworkImage('https://cdn-icons-png.flaticon.com/512/2921/2921222.png'),
                width: 80,
              ),
              const SizedBox(height: 20),

              // Поля: Ім'я, Логін, Пароль
              const TextField(
                decoration: InputDecoration(labelText: 'Full Name', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 10),
              const TextField(
                decoration: InputDecoration(labelText: 'Login', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 10),
              const TextField(
                obscureText: true,
                decoration: InputDecoration(labelText: 'Password', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 20),

              // Кнопка реєстрації
              ElevatedButton(
                onPressed: () => {
                  showDialog(
                    context: context,
                    builder: (BuildContext ctx) {
                      return const AlertDialog(
                        title: Text('Message'),
                        content: Text("Registration logic here"),
                      );
                    },
                  )
                },
                child: const Text("Register"),
              ),
              const SizedBox(height: 10),

              // Кнопка повернення назад
              OutlinedButton(
                onPressed: () => {
                  Navigator.pop(context)
                },
                child: const Text("Back to Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}