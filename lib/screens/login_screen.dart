import 'package:flutter/material.dart';

import '../contract/keys.dart';
import '../contract/service_scope.dart';
import '../contract/services.dart';
import 'doctors_screen.dart';

import 'package:dotted_border/dotted_border.dart';

//stateful because of error messages, automatic navigation, and text controllers
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  //error to be previewed as the red text
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit(bool register) async {
    setState(() => _error = null);
    // betendah el auth service el connected be firebase
    final auth = ServiceScope.of(context).auth;

    try {
      if (register) {
        await auth.register(_email.text.trim(), _password.text);
      } else {
        await auth.signIn(_email.text.trim(), _password.text);
      }
      // automatic navigation
      //mounted checks that the screen is still active
      if (!mounted) return;
      //push repplacement 3ashan ma3rafsh arga3 lel login

      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const DoctorsScreen()),
      );
    } on AuthFailure catch (e) {
      if (mounted) setState(() => _error = e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MediBook'),
        backgroundColor: const Color(0xFF00897B),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(Icons.local_hospital, size: 120, color: Colors.blue.shade700),
            Text('MediBook', style: Theme.of(context).textTheme.headlineMedium),
            Text(
              'Student Id: 22P0222',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 24),
            Form(
              child: Column(
                children: [
                  DottedBorder(
                    options: RoundedRectDottedBorderOptions(
                      radius: const Radius.circular(12),
                      dashPattern: [8, 4],
                      strokeWidth: 1.5,
                      color: Colors.blue,
                    ),
                    child: TextField(
                      key: K.email,
                      controller: _email,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.all(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DottedBorder(
                    options: RoundedRectDottedBorderOptions(
                      radius: const Radius.circular(12),
                      dashPattern: [8, 4],
                      strokeWidth: 1.5,
                      color: Colors.blue,
                    ),
                    child: TextField(
                      key: K.password,
                      controller: _password,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: 'Password',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.all(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    key: K.signIn,
                    onPressed: () => _submit(false),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00897B),
                      fixedSize: const Size.fromHeight(48),
                      minimumSize: const Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Sign in',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    key: K.register,
                    onPressed: () => _submit(true),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00897B),
                      fixedSize: const Size.fromHeight(48),
                      minimumSize: const Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Create account',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  if (_error != null)
                    Text(
                      key: K.loginError,
                      _error!,
                      style: const TextStyle(color: Colors.red),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
