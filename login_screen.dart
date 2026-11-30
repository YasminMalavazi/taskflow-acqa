import 'package:flutter/material.dart';
import 'calendario_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomeController = TextEditingController();
  final _emailController = TextEditingController();
  final _senhaController = TextEditingController();
  bool _modoCadastro = false;
  bool _mostrarSenha = false;

  @override
  void dispose() {
    _nomeController.dispose();
    _emailController.dispose();
    _senhaController.dispose();
    super.dispose();
  }

  void _continuar() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const CalendarioScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    const roxo = Color(0xFF7656E8);
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF7656E8), Color(0xFF9A7CF4), Color(0xFFFFB17E)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Icon(Icons.auto_awesome, color: Colors.white, size: 58),
                  const SizedBox(height: 10),
                  const Text(
                    'TaskFlow',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Organize seus dias. Realize seus planos.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  const SizedBox(height: 30),
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.12),
                          blurRadius: 24,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            _modoCadastro ? 'Crie sua conta' : 'Bem-vinda de volta!',
                            style: const TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF30264A),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _modoCadastro
                                ? 'Preencha os dados para começar.'
                                : 'Entre para acessar sua organização diária.',
                            style: const TextStyle(color: Colors.black54),
                          ),
                          const SizedBox(height: 22),
                          if (_modoCadastro) ...[
                            TextFormField(
                              controller: _nomeController,
                              decoration: _decoracao('Nome', Icons.person_outline),
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? 'Informe seu nome'
                                  : null,
                            ),
                            const SizedBox(height: 14),
                          ],
                          TextFormField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            decoration: _decoracao('E-mail', Icons.email_outlined),
                            validator: (v) {
                              if (v == null || !v.contains('@')) return 'Informe um e-mail válido';
                              return null;
                            },
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _senhaController,
                            obscureText: !_mostrarSenha,
                            decoration: _decoracao('Senha', Icons.lock_outline).copyWith(
                              suffixIcon: IconButton(
                                onPressed: () => setState(() => _mostrarSenha = !_mostrarSenha),
                                icon: Icon(_mostrarSenha ? Icons.visibility_off : Icons.visibility),
                              ),
                            ),
                            validator: (v) => (v == null || v.length < 4)
                                ? 'A senha deve ter pelo menos 4 caracteres'
                                : null,
                          ),
                          const SizedBox(height: 22),
                          FilledButton(
                            onPressed: _continuar,
                            style: FilledButton.styleFrom(
                              backgroundColor: roxo,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                            ),
                            child: Text(_modoCadastro ? 'Criar conta' : 'Entrar'),
                          ),
                          const SizedBox(height: 12),
                          TextButton(
                            onPressed: () => setState(() => _modoCadastro = !_modoCadastro),
                            child: Text(
                              _modoCadastro ? 'Já tenho uma conta • Fazer login' : 'Ainda não tem conta? Cadastre-se',
                              style: const TextStyle(color: roxo, fontWeight: FontWeight.w600),
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Demonstração acadêmica: os dados não são enviados para um servidor.',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 11, color: Colors.black45),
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
    );
  }

  InputDecoration _decoracao(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: const Color(0xFF8A76C9)),
      filled: true,
      fillColor: const Color(0xFFF7F4FF),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFF7656E8), width: 1.5),
      ),
    );
  }
}
