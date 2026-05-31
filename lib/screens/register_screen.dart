import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../services/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState
    extends State<RegisterScreen> {

  final _nameCtrl =
  TextEditingController();

  final _emailCtrl =
  TextEditingController();

  final _passCtrl =
  TextEditingController();

  final _confirmCtrl =
  TextEditingController();

  bool _agree = false;

  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.background,

      body: SingleChildScrollView(

        child: Column(
          children: [

            // Header
            Container(
              width: double.infinity,
              height: 180,

              decoration: const BoxDecoration(
                color: AppColors.black,

                borderRadius:
                BorderRadius.only(
                  bottomLeft:
                  Radius.circular(24),

                  bottomRight:
                  Radius.circular(24),
                ),
              ),

              child: Stack(
                children: [

                  Positioned.fill(

                    child: ClipRRect(

                      borderRadius:
                      const BorderRadius.only(
                        bottomLeft:
                        Radius.circular(24),

                        bottomRight:
                        Radius.circular(24),
                      ),

                      child: Opacity(
                        opacity: 0.3,

                        child: CustomPaint(
                          painter:
                          CheckeredPainter(),
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding:
                    const EdgeInsets.all(28),

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      mainAxisAlignment:
                      MainAxisAlignment.center,

                      children: [

                        Container(
                          width: 32,
                          height: 3,
                          color: AppColors.white,
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          'REGISTER',

                          style: TextStyle(
                            fontSize: 24,
                            fontWeight:
                            FontWeight.bold,

                            color:
                            AppColors.white,

                            letterSpacing: 2,
                          ),
                        ),

                        RichText(
                          text: const TextSpan(
                            children: [

                              TextSpan(
                                text: 'Ocean',

                                style: TextStyle(
                                  color:
                                  AppColors.white,

                                  fontWeight:
                                  FontWeight.bold,

                                  fontSize: 28,
                                ),
                              ),

                              TextSpan(
                                text: 'Lens',

                                style: TextStyle(
                                  color:
                                  AppColors.primary,

                                  fontWeight:
                                  FontWeight.bold,

                                  fontSize: 28,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          width: 32,
                          height: 3,
                          color: AppColors.white,
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          'BUAT AKUN UNTUK AKSES PENUH EDITORIAL KAMI.',

                          style: TextStyle(
                            fontSize: 10,
                            color:
                            AppColors.white,

                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Form
            Padding(
              padding:
              const EdgeInsets.all(24),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  _buildLabel(
                    'NAMA LENGKAP',
                  ),

                  const SizedBox(height: 8),

                  _buildTextField(
                    controller: _nameCtrl,
                    hint: '',
                  ),

                  const SizedBox(height: 16),

                  _buildLabel(
                    'ALAMAT EMAIL',
                  ),

                  const SizedBox(height: 8),

                  _buildTextField(
                    controller: _emailCtrl,
                    hint: '',
                  ),

                  const SizedBox(height: 16),

                  _buildLabel(
                    'KATA SANDI',
                  ),

                  const SizedBox(height: 8),

                  _buildTextField(
                    controller: _passCtrl,
                    hint: '••••••••',
                    obscure: true,
                  ),

                  const SizedBox(height: 16),

                  _buildLabel(
                    'KONFIRMASI KATASANDI',
                  ),

                  const SizedBox(height: 8),

                  _buildTextField(
                    controller: _confirmCtrl,
                    hint: '••••••••',
                    obscure: true,
                  ),

                  const SizedBox(height: 16),

                  Row(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      Checkbox(
                        value: _agree,

                        onChanged: (value) {

                          setState(() {
                            _agree =
                                value ?? false;
                          });
                        },
                      ),

                      Expanded(
                        child: RichText(
                          text: const TextSpan(
                            text:
                            'Saya menyetujui ',

                            style: TextStyle(
                              color:
                              AppColors.darkGrey,

                              fontSize: 12,
                            ),

                            children: [

                              TextSpan(
                                text:
                                'Ketentuan Layanan',

                                style: TextStyle(
                                  decoration:
                                  TextDecoration
                                      .underline,

                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),

                              TextSpan(
                                text: ' dan ',
                              ),

                              TextSpan(
                                text:
                                'Kebijakan Privasi',

                                style: TextStyle(
                                  decoration:
                                  TextDecoration
                                      .underline,

                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),

                              TextSpan(
                                text:
                                ' OceanLens.',
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton(

                      onPressed: () async {

                        if (!_agree) {

                          ScaffoldMessenger.of(
                              context)
                              .showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Setujui syarat layanan dulu",
                              ),
                            ),
                          );

                          return;
                        }

                        if (_passCtrl.text !=
                            _confirmCtrl.text) {

                          ScaffoldMessenger.of(
                              context)
                              .showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Password tidak sama",
                              ),
                            ),
                          );

                          return;
                        }

                        try {

                          setState(() {
                            _isLoading = true;
                          });

                          await AuthService
                              .register(
                            name:
                            _nameCtrl.text
                                .trim(),

                            email:
                            _emailCtrl.text
                                .trim(),

                            password:
                            _passCtrl.text
                                .trim(),
                          );

                          if (!context.mounted)
                            return;

                          Navigator
                              .pushReplacementNamed(
                            context,
                            '/home',
                          );

                        } on FirebaseAuthException catch (e) {

                          print(e.code);
                          print(e.message);

                          String message =
                              "Gagal membuat akun";

                          if (e.code ==
                              'email-already-in-use') {

                            message =
                            "Email sudah digunakan";
                          }

                          else if (e.code ==
                              'weak-password') {

                            message =
                            "Password terlalu lemah";
                          }

                          else if (e.code ==
                              'invalid-email') {

                            message =
                            "Format email tidak valid";
                          }

                          ScaffoldMessenger.of(
                              context)
                              .showSnackBar(
                            SnackBar(
                              content:
                              Text(message),
                            ),
                          );

                        } finally {

                          setState(() {
                            _isLoading = false;
                          });
                        }
                      },

                      style:
                      ElevatedButton.styleFrom(
                        backgroundColor:
                        AppColors.primary,

                        foregroundColor:
                        AppColors.black,

                        padding:
                        const EdgeInsets
                            .symmetric(
                          vertical: 16,
                        ),

                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(
                              30),
                        ),

                        elevation: 0,
                      ),

                      child: _isLoading

                          ? const SizedBox(
                        width: 20,
                        height: 20,

                        child:
                        CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )

                          : const Text(
                        'DAFTAR AKUN',

                        style: TextStyle(
                          fontWeight:
                          FontWeight.bold,

                          letterSpacing: 2,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  Center(
                    child: GestureDetector(

                      onTap: () =>
                          Navigator.pop(
                            context,
                          ),

                      child: RichText(
                        text: const TextSpan(
                          text:
                          'SUDAH MEMILIKI AKUN? ',

                          style: TextStyle(
                            color: AppColors.grey,
                            fontSize: 11,
                            letterSpacing: 1,
                          ),

                          children: [

                            TextSpan(
                              text:
                              'MASUK DI SINI',

                              style: TextStyle(
                                color:
                                AppColors.black,

                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {

    return Text(
      text,

      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.bold,
        letterSpacing: 1,
      ),
    );
  }

  Widget _buildTextField({

    required TextEditingController
    controller,

    String hint = '',

    bool obscure = false,

  }) {

    return TextField(

      controller: controller,

      obscureText: obscure,

      decoration: InputDecoration(
        hintText: hint,

        filled: true,

        fillColor: AppColors.white,

        border: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(12),

          borderSide: BorderSide.none,
        ),

        contentPadding:
        const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
    );
  }
}