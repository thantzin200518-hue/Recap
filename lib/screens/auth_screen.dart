import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _register = false;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose(); _email.dispose(); _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() { _busy = true; _error = null; });
    try {
      if (_register) {
        await AuthService().register(_email.text, _password.text, _name.text);
      } else {
        await AuthService().signIn(_email.text, _password.text);
      }
      if (mounted) Navigator.pop(context);
    } on FirebaseAuthException catch (e) {
      setState(() => _error = e.message ?? e.code);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('CINE RECAP')),
    body: Center(child: SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Form(key: _formKey, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Icon(Icons.movie_creation_outlined, size: 64, color: Color(0xFFE50914)),
        const SizedBox(height: 16),
        Text(_register ? 'Create account' : 'Welcome back',
          textAlign: TextAlign.center, style: const TextStyle(fontSize: 27, fontWeight: FontWeight.bold)),
        const SizedBox(height: 24),
        if (_register) TextFormField(controller: _name, decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder()),
          validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter your name' : null),
        if (_register) const SizedBox(height: 12),
        TextFormField(controller: _email, keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
          validator: (v) => (v == null || !v.contains('@')) ? 'Enter a valid email' : null),
        const SizedBox(height: 12),
        TextFormField(controller: _password, obscureText: true,
          decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder()),
          validator: (v) => (v == null || v.length < 6) ? 'Use at least 6 characters' : null),
        if (_error != null) Padding(padding: const EdgeInsets.only(top: 12), child: Text(_error!, style: const TextStyle(color: Colors.redAccent))),
        const SizedBox(height: 18),
        FilledButton(onPressed: _busy ? null : _submit,
          child: _busy ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2)) : Text(_register ? 'Create account' : 'Sign in')),
        TextButton(onPressed: _busy ? null : () => setState(() { _register = !_register; _error = null; }),
          child: Text(_register ? 'Already have an account? Sign in' : 'New here? Create an account')),
      ])),
    )),
  );
}
