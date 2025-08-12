import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/password_field.dart';
import '../widgets/theme_switch.dart';
import '../providers/auth_provider.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  SignUpScreenState createState() => SignUpScreenState();
}

class SignUpScreenState extends State<SignUpScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  late final AnimationController _ctrl;
  late final Animation<double> _fieldsAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fieldsAnim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign Up'),
        actions: [ThemeSwitch()], // شيلت const
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              FadeTransition(
                opacity: _fieldsAnim,
                child: CustomTextField(
                  controller: _nameController,
                  hint: 'Full name',
                  validator: (v) =>
                      v != null && v.isNotEmpty ? null : 'Required',
                ),
              ),
              const SizedBox(height: 12),
              FadeTransition(
                opacity: _fieldsAnim,
                child: CustomTextField(
                  controller: _phoneController,
                  hint: 'Phone number',
                  keyboardType: TextInputType.phone,
                  validator: (v) =>
                      v != null && v.length >= 8 ? null : 'Enter valid phone',
                ),
              ),
              const SizedBox(height: 12),
              FadeTransition(
                opacity: _fieldsAnim,
                child: CustomTextField(
                  controller: _addressController,
                  hint: 'Address',
                  validator: (v) =>
                      v != null && v.isNotEmpty ? null : 'Required',
                ),
              ),
              const SizedBox(height: 12),
              FadeTransition(
                opacity: _fieldsAnim,
                child: CustomTextField(
                  controller: _emailController,
                  hint: 'Email',
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) =>
                      v != null && v.contains('@') ? null : 'Enter valid email',
                ),
              ),
              const SizedBox(height: 12),
              FadeTransition(
                opacity: _fieldsAnim,
                child: PasswordField(
                  controller: _passwordController,
                  hint: 'Password',
                ),
              ),
              const SizedBox(height: 12),
              FadeTransition(
                opacity: _fieldsAnim,
                child: PasswordField(
                  controller: _confirmPasswordController,
                  hint: 'Confirm Password',
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Required';
                    if (v != _passwordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () async {
                  if (_formKey.currentState?.validate() ?? false) {
                    await auth.register(
                      _nameController.text.trim(),
                      _emailController.text.trim(),
                      _passwordController.text,
                      phone: _phoneController.text.trim(),
                      address: _addressController.text.trim(),
                    );

                    if (!mounted)
                      return; // عشان error use_build_context_synchronously
                    Navigator.of(context).pushReplacementNamed('/home');
                  }
                },
                child: const Text('Sign up'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
