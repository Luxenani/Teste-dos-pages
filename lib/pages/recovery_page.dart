import 'package:flutter/material.dart';

class RecoveryPage extends StatefulWidget {
  const RecoveryPage({super.key});

  @override
  State<RecoveryPage> createState() => _RecoveryPageState();
}

class _RecoveryPageState extends State<RecoveryPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();

  // Definindo as cores padrão do aplicativo
  final Color navy = const Color(0xFF1E2E45);
  final Color verde = const Color(0xFF16A34A);

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  void _enviarLink() async {
    if (_formKey.currentState!.validate()) {
      // Simulação: Aqui você chamaria um serviço para enviar o e-mail de recuperação.
      
      // Feedback visual para o usuário
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Um link de recuperação foi enviado para ${_email.text}.'),
          backgroundColor: verde,
          duration: const Duration(seconds: 4),
        ),
      );

      // Limpa o campo e volta para a tela de Login
      await Future.delayed(const Duration(milliseconds: 2000));
      if (!mounted) return;
      Navigator.pop(context); 
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Usando a cor primária Navy na AppBar, seguindo o padrão de Login/Cadastro
        backgroundColor: navy,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text('RECUPERAR SENHA', style: TextStyle(letterSpacing: 1)),
        leadingWidth: 160,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                // Ícone da aplicação (usando icone.png)
                Image.asset(
                  'assets/images/icone.png', 
                  width: 28, 
                  height: 28, 
                ),
                const SizedBox(width: 8), 
              ],
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Título e instrução
                    Text(
                      'Esqueceu a senha?',
                      style: Theme.of(context).textTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Insira seu e-mail abaixo para receber um link de recuperação.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black54),
                    ),
                    const SizedBox(height: 30),

                    // Campo E-mail
                    TextFormField(
                      controller: _email,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(hintText: 'E-mail'),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Preencha o e-mail';
                        }
                        final ok = RegExp(
                          r'^[^@]+@[^@]+\.[^@]+',
                        ).hasMatch(v.trim());
                        return ok ? null : 'E-mail inválido';
                      },
                    ),
                    const SizedBox(height: 24),

                    // Botão ENVIAR LINK
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: verde, // Usando o verde para destaque da ação
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 2,
                        ),
                        onPressed: _enviarLink,
                        child: const Text('ENVIAR LINK DE RECUPERAÇÃO'),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Botão Voltar
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        'Voltar para o Login',
                        style: TextStyle(color: navy),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}