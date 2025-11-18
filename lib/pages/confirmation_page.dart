import 'dart:async';
import 'package:flutter/material.dart';

class ConfirmationPage extends StatefulWidget {
  // O construtor espera o caminho para onde deve redirecionar. 
  // Neste caso, vamos apenas retornar (pop) para a tela anterior (Login).
  const ConfirmationPage({super.key});

  @override
  State<ConfirmationPage> createState() => _ConfirmationPageState();
}

class _ConfirmationPageState extends State<ConfirmationPage> {
  // Variáveis para controle do temporizador.
  late Timer _timer;
  static const int _delaySeconds = 5;

  @override
  void initState() {
    super.initState();
    // Inicia o temporizador que chama _redirectToLogin após 5 segundos.
    _timer = Timer(const Duration(seconds: _delaySeconds), _redirectToLogin);
  }

  @override
  void dispose() {
    // Cancela o temporizador quando a página é fechada para evitar erros.
    _timer.cancel();
    super.dispose();
  }

  // Função para navegar de volta para a tela de Login.
  // Assumimos que a tela de Login está logo abaixo desta na pilha de navegação.
  void _redirectToLogin() {
    if (mounted) {
      // Usa pop para voltar para a tela anterior (Login, neste caso).
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF1E2E45);
    const verde = Color(0xFF16A34A);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false, // Remove o botão de voltar padrão
        title: const Text('CADASTRO CONCLUÍDO', style: TextStyle(letterSpacing: 1)),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                // Ícone de sucesso grande
                const CircleAvatar(
                  radius: 60,
                  backgroundColor: verde,
                  child: Icon(
                    Icons.check_circle_outline,
                    color: Colors.white,
                    size: 80,
                  ),
                ),
                const SizedBox(height: 30),
                // Mensagem principal
                Text(
                  'Sua conta foi criada com sucesso!',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: navy,
                        fontWeight: FontWeight.bold,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 15),
                // Mensagem de redirecionamento
                Text(
                  'Você será redirecionado para a tela de login em $_delaySeconds segundos.',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.black54,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 50),
                // Botão de retorno manual
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: navy,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 2,
                    ),
                    onPressed: () {
                      _timer.cancel(); // Cancela o timer automático
                      _redirectToLogin(); // Redireciona imediatamente
                    },
                    child: const Text('RETORNAR AO LOGIN'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}