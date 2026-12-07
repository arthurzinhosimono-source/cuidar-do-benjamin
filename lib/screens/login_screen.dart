
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_login_facebook/flutter_login_facebook.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GoogleSignIn googleSignIn = GoogleSignIn.instance;
  final FacebookLogin facebookLogin = FacebookLogin();

  bool loading = false;

  void openHome() {
    Navigator.pushReplacementNamed(context, '/pregnancy');
  }

  Future<void> loginGoogle() async {
    setState(() => loading = true);

    try {
      await googleSignIn.initialize();

      if (!googleSignIn.supportsAuthenticate()) {
        throw Exception('Login Google não disponível nesta plataforma.');
      }

      final account = await googleSignIn.authenticate();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Olá, ${account.displayName ?? account.email}!')),
      );

      openHome();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro no Google: $e')),
      );
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  Future<void> loginFacebook() async {
    setState(() => loading = true);

    try {
      final result = await facebookLogin.logIn(
        permissions: [
          FacebookPermission.publicProfile,
          FacebookPermission.email,
        ],
      );

      if (result.status == FacebookLoginStatus.success) {
        if (!mounted) return;
        openHome();
      } else if (result.status == FacebookLoginStatus.error) {
        throw Exception(result.error);
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro no Facebook: $e')),
      );
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/logos_and_buttons/mamypoko_logo.png',
                  height: 110,
                ),

                const SizedBox(height: 20),

                Image.asset(
                  'assets/characters/pokochan.png',
                  height: 190,
                ),

                const SizedBox(height: 20),

                const Text(
                  'Bem-vindo ao MamyPoko BR!',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF7138A8),
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 25),

                if (loading)
                  const CircularProgressIndicator()
                else ...[
                  SizedBox(
                    width: double.infinity,
                    child: InkWell(
                      onTap: loginFacebook,
                      child: Image.asset(
                        'assets/logos_and_buttons/login_facebook_button.png',
                        height: 55,
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  SizedBox(
                    width: double.infinity,
                    child: InkWell(
                      onTap: loginGoogle,
                      child: Image.asset(
                        'assets/logos_and_buttons/login_google_button.png',
                        height: 55,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: openHome,
                    child: const Text('Entrar sem login'),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
