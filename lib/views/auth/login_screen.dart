import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state_provider.dart';
import '../../core/constants/colors.dart';
import '../home/home_screen.dart';
import '../admin/admin_shell_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(vsync: this, duration: const Duration(seconds: 3))..repeat(reverse: true);
    _glowAnimation = Tween<double>(begin: 10, end: 25).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _glowController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppStateProvider>(context);

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Background ambient glow light
            Positioned(
              top: -80,
              left: -80,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryPurple.withOpacity(0.15),
                ),
              ),
            ),
            Positioned(
              bottom: -100,
              right: -100,
              child: Container(
                width: 350,
                height: 350,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.lightPurpleAccent.withOpacity(0.12),
                ),
              ),
            ),

            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 16.0),
                  physics: const BouncingScrollPhysics(),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Animated Brand Emblem
                        Container(
                          padding: const EdgeInsets.all(22),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF9D4EDD), Color(0xFF3C096C)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primaryPurple.withOpacity(0.5),
                                blurRadius: 20,
                              )
                            ],
                            border: Border.all(color: AppColors.lightPurpleAccent.withOpacity(0.5), width: 1.5),
                          ),
                          child: const Icon(Icons.flight_takeoff_rounded, size: 48, color: Colors.white),
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'DESTINO',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 34,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 6.0,
                            shadows: [
                              Shadow(color: AppColors.lightPurpleAccent, blurRadius: 12),
                            ],
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'LUXURY EXPLORATION GATEWAY',
                          style: TextStyle(color: AppColors.textSecondary, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 2.0),
                        ),

                        const SizedBox(height: 36),

                        // Glowing Glassmorphic Container
                        AnimatedBuilder(
                          animation: _glowAnimation,
                          builder: (context, child) {
                            return Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: AppColors.cardObsidian.withOpacity(0.85),
                                borderRadius: BorderRadius.circular(28),
                                border: Border.all(color: AppColors.primaryPurple.withOpacity(0.35), width: 1.5),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.primaryPurple.withOpacity(0.3),
                                    blurRadius: _glowAnimation.value,
                                    spreadRadius: 1,
                                  )
                                ],
                              ),
                              child: child,
                            );
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Login to Account', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 18),
                              TextFormField(
                                controller: _emailController,
                                style: const TextStyle(color: Colors.white, fontSize: 14),
                                decoration: InputDecoration(
                                  labelText: 'Email Address',
                                  labelStyle: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                                  prefixIcon: const Icon(Icons.email_outlined, color: AppColors.lightPurpleAccent, size: 20),
                                  filled: true,
                                  fillColor: AppColors.obsidianBackground,
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: BorderSide(color: AppColors.lightPurpleAccent.withOpacity(0.8), width: 1.5),
                                  ),
                                ),
                                validator: (val) => val == null || val.trim().isEmpty ? 'Please enter a valid email' : null,
                              ),
                              const SizedBox(height: 16),
                              TextFormField(
                                controller: _passwordController,
                                obscureText: true,
                                style: const TextStyle(color: Colors.white, fontSize: 14),
                                decoration: InputDecoration(
                                  labelText: 'Password',
                                  labelStyle: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                                  prefixIcon: const Icon(Icons.lock_outline, color: AppColors.lightPurpleAccent, size: 20),
                                  filled: true,
                                  fillColor: AppColors.obsidianBackground,
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: BorderSide(color: AppColors.lightPurpleAccent.withOpacity(0.8), width: 1.5),
                                  ),
                                ),
                                validator: (val) => val == null || val.trim().isEmpty ? 'Please enter your password' : null,
                              ),
                              if (state.authError != null) ...[
                                const SizedBox(height: 14),
                                Text(
                                  state.authError!,
                                  style: const TextStyle(color: AppColors.errorCrimson, fontSize: 12, fontWeight: FontWeight.bold),
                                ),
                              ],
                              const SizedBox(height: 24),
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primaryPurple,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                    elevation: 5,
                                    shadowColor: AppColors.primaryPurple,
                                  ),
                                  onPressed: () async {
                                    if (_formKey.currentState!.validate()) {
                                      final success = await state.signIn(
                                        _emailController.text.trim(),
                                        _passwordController.text.trim(),
                                      );
                                      if (success && mounted) {
                                        if (state.isAdmin) {
                                          Navigator.of(context).pushReplacement(
                                            MaterialPageRoute(builder: (_) => const AdminShellScreen()),
                                          );
                                        } else {
                                          Navigator.of(context).pushReplacement(
                                            MaterialPageRoute(builder: (_) => const HomeScreen()),
                                          );
                                        }
                                      }
                                    }
                                  },
                                  child: state.isLoading
                                      ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                                      : const Text('PORTAL ACCESS', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 2.0)),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Portal Signup Redirect
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => const RegisterScreen()),
                            );
                          },
                          child: RichText(
                            text: const TextSpan(
                              text: "New Explorer? ",
                              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
                              children: [
                                TextSpan(
                                  text: "Request Account Setup",
                                  style: TextStyle(color: AppColors.lightPurpleAccent, fontWeight: FontWeight.bold, decoration: TextDecoration.underline),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
