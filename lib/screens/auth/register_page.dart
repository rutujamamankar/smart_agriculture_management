import 'package:flutter/material.dart';
import '../../services/session_service.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  @override
  State<RegisterPage> createState() =>
      _RegisterPageState();
}
class _RegisterPageState
    extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _farm = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  bool _obscure = true;
  bool _obscureConfirm = true;
  bool _agree = false;
  bool _loading = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _farm.dispose();
    _password.dispose();
    _confirm.dispose();

    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (!_agree) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Please accept the terms to continue.',
          ),
        ),
      );

      return;
    }

    setState(() {
      _loading = true;
    });

    await SessionService.register(
      name: _name.text,
      email: _email.text,
      phone: _phone.text,
      farmName: _farm.text,
      password: _password.text,
    );

    await Future.delayed(
      const Duration(milliseconds: 500),
    );

    if (!mounted) return;

    setState(() {
      _loading = false;
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Registration successful. Please login.',
        ),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text(
          'Create Account..!!',
          style: TextStyle(
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding:
            const EdgeInsets.fromLTRB(
              22,
              10,
              22,
              30,
            ),
            child: ConstrainedBox(
              constraints:
              const BoxConstraints(
                maxWidth: 560,
              ),
              child: Container(
                padding:
                const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(28),
                  border: Border.all(
                    color: AppColors.border,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary
                          .withValues(alpha: 0.06),
                      blurRadius: 28,
                      offset:
                      const Offset(0, 14),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      _header(),

                      const SizedBox(height: 22),

                      _field(
                        'Full Name',
                        _name,
                        Icons.person_outline,
                        'Enter your full name',
                      ),

                      _field(
                        'Email Address',
                        _email,
                        Icons.email_outlined,
                        'Enter your email',
                        keyboard:
                        TextInputType.emailAddress,
                      ),

                      _field(
                        'Phone Number',
                        _phone,
                        Icons.phone_outlined,
                        '10-digit mobile number',
                        keyboard:
                        TextInputType.phone,
                      ),

                      _field(
                        'Farm Name',
                        _farm,
                        Icons.agriculture_outlined,
                        'Enter your farm name',
                      ),

                      _passwordField(),

                      _confirmField(),

                      CheckboxListTile(
                        value: _agree,
                        onChanged: (value) {
                          setState(() {
                            _agree =
                                value ?? false;
                          });
                        },
                        contentPadding:
                        EdgeInsets.zero,
                        controlAffinity:
                        ListTileControlAffinity
                            .leading,
                        title: const Text(
                          'I agree to the terms and conditions',
                          style: AppTextStyles
                              .bodyMedium,
                        ),
                      ),

                      const SizedBox(height: 10),

                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          onPressed:
                          _loading
                              ? null
                              : _register,
                          child: _loading
                              ? const SizedBox(
                            width: 22,
                            height: 22,
                            child:
                            CircularProgressIndicator(
                              color:
                              Colors.white,
                              strokeWidth: 2.5,
                            ),
                          )
                              : const Text(
                            'CREATE ACCOUNT',
                            style:
                            AppTextStyles
                                .button,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Row(
      children: [
        Container(
          width: 58,
          height: 58,
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: AppColors.lightGreen,
            borderRadius:
            BorderRadius.circular(18),
          ),
          child: ClipRRect(
            borderRadius:
            BorderRadius.circular(13),
            child: Image.asset(
              'lib/assets/images/agrinova_logo.jpg',
              fit: BoxFit.cover,
            ),
          ),
        ),

        const SizedBox(width: 14),

        const Expanded(
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Text(
                'Join AgriNova',
                style: AppTextStyles.heading2,
              ),
              SizedBox(height: 4),
              Text(
                'Create your smart farming account',
                style:
                AppTextStyles.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _field(
      String label,
      TextEditingController controller,
      IconData icon,
      String hint, {
        TextInputType? keyboard,
      }) {
    return Padding(
      padding:
      const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextStyles.label,
          ),

          const SizedBox(height: 7),

          TextFormField(
            controller: controller,
            keyboardType: keyboard,
            decoration: InputDecoration(
              hintText: hint,
              prefixIcon: Icon(icon),
            ),
            validator: (value) {
              if (value == null ||
                  value.trim().isEmpty) {
                return '$label is required';
              }

              if (label ==
                  'Phone Number' &&
                  !RegExp(r'^\d{10}$')
                      .hasMatch(
                    value.trim(),
                  )) {
                return 'Enter a valid 10-digit number';
              }

              if (label ==
                  'Email Address' &&
                  !RegExp(
                    r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                  ).hasMatch(
                    value.trim(),
                  )) {
                return 'Enter a valid email';
              }

              return null;
            },
          ),
        ],
      ),
    );
  }

  Widget _passwordField() {
    return Padding(
      padding:
      const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          const Text(
            'Password',
            style: AppTextStyles.label,
          ),

          const SizedBox(height: 7),

          TextFormField(
            controller: _password,
            obscureText: _obscure,
            decoration: InputDecoration(
              hintText:
              'Minimum 6 characters',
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
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
            validator: (value) {
              if (value == null ||
                  value.length < 6) {
                return 'Password must be at least 6 characters';
              }

              return null;
            },
          ),
        ],
      ),
    );
  }

  Widget _confirmField() {
    return Padding(
      padding:
      const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          const Text(
            'Confirm Password',
            style: AppTextStyles.label,
          ),

          const SizedBox(height: 7),

          TextFormField(
            controller: _confirm,
            obscureText: _obscureConfirm,
            decoration: InputDecoration(
              hintText:
              'Re-enter your password',
              prefixIcon: const Icon(
                Icons.lock_reset_outlined,
              ),
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    _obscureConfirm =
                    !_obscureConfirm;
                  });
                },
                icon: Icon(
                  _obscureConfirm
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
            validator: (value) {
              if (value != _password.text) {
                return 'Passwords do not match';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }
}