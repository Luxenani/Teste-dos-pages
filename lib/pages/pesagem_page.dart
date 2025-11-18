import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart'; // Importação do pacote de gráfico
import 'dart:async';
import 'dart:math';

class PesagemPage extends StatefulWidget {
  const PesagemPage({super.key});

  @override
  State<PesagemPage> createState() => _PesagemPageState();
}

class _PesagemPageState extends State<PesagemPage> {
  // Cores constantes para o escopo da classe
  final Color navy = const Color(0xFF1E2E45);
  final Color verde = const Color(0xFF16A34A);
  final Color bgCircle = const Color(0xFFE5E7EB);

  double pesoAtual = 2.80;
  // Histórico limitado a 8 pontos para simular janela de tempo no gráfico
  List<double> historico = [2.75, 2.81, 2.68, 2.90, 2.85];
  late Timer _timer;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    // Inicia o timer para simular a pesagem em tempo real a cada 3 segundos
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      _atualizarPeso();
    });
  }

  @override
  void dispose() {
    // É crucial cancelar o timer quando o widget for descartado para evitar vazamento de memória
    _timer.cancel();
    super.dispose();
  }

  // Função para simular a variação de peso e atualizar o estado
  void _atualizarPeso() {
    // Gera uma variação aleatória de +/- 0.05kg em torno da média (2.80kg)
    double variacao =
        (_random.nextDouble() - 0.5) * 0.10; // entre -0.05 e +0.05
    double novoPeso = 2.80 + variacao;

    setState(() {
      pesoAtual = double.parse(novoPeso.toStringAsFixed(2));

      // 1. Atualiza o Histórico do Gráfico
      historico.add(pesoAtual);
      // Remove o ponto mais antigo se a lista exceder 8 (simulando gráfico em movimento)
      if (historico.length > 8) {
        historico.removeAt(0);
      }
    });
  }

  // O bloco LineTouchData (tooltip) foi removido para evitar a incompatibilidade com tooltipStyle.
  // A visualização dos dados agora depende da visibilidade de TODOS os pontos
  // no gráfico e da tabela detalhada abaixo.

  // Configura a exibição dos pontos (dots)
  // MOSTRA TODOS OS PONTOS, com o último ponto destacado, como alternativa visual.
  FlDotData _getDotData(int index) {
    // Para todos os pontos (exceto o último), usa um ponto menor e simples
    final isLast = index == historico.length - 1;

    return FlDotData(
      show: true, // Garante que o dotData está ativo
      getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
        // Ponto maior para o valor atual, menor para o histórico
        radius: isLast ? 4 : 3,
        color: navy,
        // Borda branca mais grossa para o ponto atual, mais fina para o histórico
        strokeWidth: isLast ? 2 : 1,
        strokeColor: isLast ? Colors.white : Colors.white70,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF1E2E45);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: navy,
        surfaceTintColor: Colors.transparent,
        elevation: 1,
        title: const Text(
          'PESAGEM',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
        leadingWidth: 180,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                // Ícone da aplicação
                Image.asset('assets/images/icone.png', width: 32, height: 32),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    'WingWeight APP',
                    style: TextStyle(
                      color: navy,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Row(
              children: [
                Icon(Icons.circle, size: 12, color: verde),
                const SizedBox(width: 4),
                Text('Conectado', style: TextStyle(color: verde, fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            children: [
              // Círculo de pesagem (com o número variando)
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: bgCircle,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 160,
                      height: 160,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: navy,
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              // Mostra o peso atual com 2 casas decimais
                              pesoAtual.toStringAsFixed(2),
                              style: const TextStyle(
                                fontSize: 46,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const Text(
                              'kg',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              // >>> INÍCIO DO TRECHO DO COEFICIENTE DIFERENCIAL
              const Text(
                'Coeficiente Diferencial:',
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              // Simples cálculo de variação (apenas mock para demonstração)
              Text(
                // COMENTÁRIO: Coeficiente Diferencial (Variação Percentual do Peso)
                '${((pesoAtual - 2.80) / 2.80 * 100).toStringAsFixed(2)}%',
                style: TextStyle(
                  // Cor baseada na variação (mock)
                  color: pesoAtual > 2.80 ? verde : Colors.red,
                  fontWeight: FontWeight.w600,
                ),
              ),
              // <<< FIM DO TRECHO DO COEFICIENTE DIFERENCIAL

              const SizedBox(height: 18),

              // Botões (Ajustado o _botao para usar fonte menor)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _botao('REGISTRAR', navy, () {
                    // TODO: ação registrar peso
                  }),
                  _botao('NOVA PESAGEM', navy, () {
                    // Texto do botão ligeiramente ajustado e fonte menor
                    // TODO: nova pesagem
                  }),
                  _botao('SALVAR LOTE', navy, () {
                    // TODO: salvar dados no backend
                  }),
                ],
              ),
              const SizedBox(height: 32),

              // Gráfico (com dados dinâmicos)
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Últimas Pesagens',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                height: 180,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F7FA),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0xFFE2E8F0),
                    width: 1.2,
                  ),
                ),
                child: LineChart(
                  LineChartData(
                    // lineTouchData REMOVIDO: Evita conflito de estilo de tooltip
                    // e dependemos agora apenas da visualização dos pontos no gráfico.

                    // Define o eixo X para mostrar apenas os 8 pontos recentes
                    minX: historico.length > 8
                        ? (historico.length - 8).toDouble()
                        : 0,
                    maxX: historico.length.toDouble() - 1,
                    // Define o eixo Y para ficar estável em torno de 2.5 a 3.0 kg
                    minY: 2.5,
                    maxY: 3.0,
                    titlesData: const FlTitlesData(show: false),
                    gridData: const FlGridData(show: false),
                    borderData: FlBorderData(show: false),
                    lineBarsData: [
                      LineChartBarData(
                        spots: [
                          // Mapeia os dados do histórico
                          for (int i = 0; i < historico.length; i++)
                            FlSpot(i.toDouble(), historico[i]),
                        ],
                        isCurved: true,
                        color: navy,
                        // Configuração dos pontos para mostrar todos e destacar o último
                        dotData: FlDotData(
                          getDotPainter: (spot, percent, barData, index) =>
                              _getDotData(index)
                                  .getDotPainter(spot, percent, barData, index),
                          checkToShowDot: (spot, barData) {
                            // Controla se o ponto deve ser mostrado
                            return _getDotData(spot.x.toInt()).show;
                          },
                        ),
                        barWidth: 3,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // tabela simples das últimas medições (mostra apenas os últimos 5)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Column(
                  children: historico.reversed
                      .take(
                          5) // Limita a visualização a apenas as 5 últimas pesagens
                      .map(
                        (p) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Pesagem ${historico.indexOf(p) + 1}'),
                              Text('${p.toStringAsFixed(2)} kg'),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget de botão, agora com tamanho de fonte menor (11) para evitar overflow
  Widget _botao(String label, Color color, VoidCallback onTap) {
    return SizedBox(
      width: 100,
      height: 40,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(
              horizontal: 4), // Adicionado padding horizontal menor
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
        ),
        onPressed: onTap,
        child: Text(
          label,
          style: const TextStyle(
              fontSize: 11, fontWeight: FontWeight.bold), // Fonte reduzida
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
