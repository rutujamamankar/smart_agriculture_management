import 'package:flutter/material.dart';
import '../../services/session_service.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../dashboard/dashboard_page.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() =>
      _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final _email = TextEditingController();
  final _password = TextEditingController();

  bool _obscure = true;
  bool _loading = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!SessionService.isRegistered) {
      _showRegisterFirst();
      return;
    }

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _loading = true;
    });

    await Future.delayed(
      const Duration(milliseconds: 700),
    );

    final success = SessionService.login(
      _email.text,
      _password.text,
    );

    if (!mounted) return;

    setState(() {
      _loading = false;
    });

    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Incorrect email or password.',
          ),
        ),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const DashboardPage(),
      ),
    );
  }

  void _showRegisterFirst() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
        title: const Text(
          'Registration required',
        ),
        content: const Text(
          'No registered account was found. '
              'Please create your account first, then login.',
        ),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                  const RegisterPage(),
                ),
              );
            },
            child: const Text('Register'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: ConstrainedBox(
              constraints:
              const BoxConstraints(
                maxWidth: 470,
              ),
              child: Column(
                children: [
                  _logo(),

                  const SizedBox(height: 22),

                  Text(
                    'Welcome Back..!!',
                    style: AppTextStyles.heading1
                        .copyWith(
                      fontSize:
                      width < 400 ? 27 : 30,
                    ),
                  ),

                  const SizedBox(height: 7),

                  const Text(
                    'Smart Agriculture Management System',
                    textAlign: TextAlign.center,
                    style:
                    AppTextStyles.bodyMedium,
                  ),

                  const SizedBox(height: 26),

                  _card(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _logo() {
    return Container(
      width: 92,
      height: 92,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(
              alpha: 0.12,
            ),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.asset(
          'lib/assets/images/agrinova_logo.jpg',
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _card() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(28),
        border: Border.all(
          color: AppColors.border,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(
              alpha: 0.07,
            ),
            blurRadius: 28,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            const Text(
              'Sign in',
              style: AppTextStyles.heading2,
            ),

            const SizedBox(height: 5),

            const Text(
              'Access your farm management dashboard',
              style: AppTextStyles.bodyMedium,
            ),

            const SizedBox(height: 22),

            const Text(
              'Email Address',
              style: AppTextStyles.label,
            ),

            const SizedBox(height: 7),

            TextFormField(
              controller: _email,
              keyboardType:
              TextInputType.emailAddress,
              decoration:
              const InputDecoration(
                hintText:
                'Enter your registered email',
                prefixIcon:
                Icon(Icons.email_outlined),
              ),
              validator: (value) {
                final email =
                    value?.trim() ?? '';

                if (email.isEmpty) {
                  return 'Email is required';
                }

                if (!RegExp(
                  r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                ).hasMatch(email)) {
                  return 'Enter a valid email';
                }
                return null;
              },
            ),
            const SizedBox(height: 17),
            const Text(
              'Password',
              style: AppTextStyles.label,
            ),
            const SizedBox(height: 7),
            TextFormField(
              controller: _password,
              obscureText: _obscure,
              decoration:
              InputDecoration(
                hintText:
                'Enter your password',
                prefixIcon: const Icon(
                  Icons.lock_outline,
                ),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _obscure = !_obscure;
                    });
                  },
                  icon: Icon(
                    _obscure
                        ? Icons
                        .visibility_outlined
                        : Icons
                        .visibility_off_outlined,
                  ),
                ),
              ),
              validator: (value) {
                if (value == null ||
                    value.isEmpty) {
                  return 'Password is required';
                }

                if (value.length < 6) {
                  return 'Minimum 6 characters';
                }

                return null;
              },
            ),

            const SizedBox(height: 22),

            SizedBox(
              height: 54,
              width: double.infinity,
              child: ElevatedButton(
                onPressed:
                _loading ? null : _login,
                child: _loading
                    ? const SizedBox(
                  width: 22,
                  height: 22,
                  child:
                  CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2.5,
                  ),
                )
                    : const Row(
                  mainAxisAlignment:
                  MainAxisAlignment
                      .center,
                  children: [
                    Icon(
                      Icons.login_rounded,
                    ),
                    SizedBox(width: 9),
                    Text(
                      'LOGIN',
                      style:
                      AppTextStyles.button,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                const Expanded(
                  child: Divider(),
                ),
                Padding(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 10,
                  ),
                  child: Text(
                    'OR',
                    style: AppTextStyles.bodySmall
                        .copyWith(
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ),
                const Expanded(
                  child: Divider(),
                ),
              ],
            ),

            const SizedBox(height: 13),

            Row(
              mainAxisAlignment:
              MainAxisAlignment.center,
              children: [
                const Text(
                  'New user?',
                  style:
                  AppTextStyles.bodyMedium,
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                        const RegisterPage(),
                      ),
                    );
                  },
                  child: const Text(
                    'Register now',
                    style: TextStyle(
                      fontWeight:
                      FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}