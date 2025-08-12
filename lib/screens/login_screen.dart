// lib/screens/login_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/password_field.dart';
import '../widgets/custom_text_field.dart';
import '../providers/auth_provider.dart';
import '../widgets/theme_switch.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key}); // استخدام super.key بدل التعليق

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  late final AnimationController _animController;
  late final Animation<double> _logoAnim;
  late final Animation<double> _emailAnim;
  late final Animation<double> _passwordAnim;
  late final Animation<double> _buttonAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _logoAnim = CurvedAnimation(
      parent: _animController,
      curve: const Interval(0.0, 0.3, curve: Curves.easeOut),
    );
    _emailAnim = CurvedAnimation(
      parent: _animController,
      curve: const Interval(0.25, 0.55, curve: Curves.easeOut),
    );
    _passwordAnim = CurvedAnimation(
      parent: _animController,
      curve: const Interval(0.45, 0.75, curve: Curves.easeOut),
    );
    _buttonAnim = CurvedAnimation(
      parent: _animController,
      curve: const Interval(0.7, 1.0, curve: Curves.easeOut),
    );

    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text('Login'), actions: [ThemeSwitch()]),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),

              // Logo Animation
              FadeTransition(
                opacity: _logoAnim,
                child: RotationTransition(
                  turns: Tween(begin: -0.02, end: 0.0).animate(_logoAnim),
                  child: Center(
                    child: Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.person,
                          size: 50,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Email Field
              FadeTransition(
                opacity: _emailAnim,
                child: CustomTextField(
                  controller: _emailController,
                  hint: 'Email',
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) =>
                      v != null && v.contains('@') ? null : 'Enter valid email',
                ),
              ),
              const SizedBox(height: 12),

              // Password Field
              FadeTransition(
                opacity: _passwordAnim,
                child: PasswordField(controller: _passwordController),
              ),
              const SizedBox(height: 18),

              // Login Button
              FadeTransition(
                opacity: _buttonAnim,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeInOut,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () async {
                      if (_formKey.currentState?.validate() ?? false) {
                        await auth.login(
                          _emailController.text.trim(),
                          _passwordController.text,
                        );
                        if (!mounted) return; // حل مشكلة الـ context بعد await
                        Navigator.of(context).pushReplacementNamed('/home');
                      }
                    },
                    child: const Text('Login'),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Go to Signup
              Center(
                child: TextButton(
                  onPressed: () => Navigator.of(context).pushNamed('/signup'),
                  child: const Text("Don't have an account? Sign up"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
