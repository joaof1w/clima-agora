import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';
import '../widgets/area_cidades.dart';
import '../widgets/painel_informacoes.dart';

/// Pontos de quebra (breakpoints) de responsividade do app.
enum TipoDispositivo { celular, tablet, desktop }

class TelaClima extends StatelessWidget {
  const TelaClima({super.key});

  TipoDispositivo _identificarDispositivo(double largura) {
    if (largura < 600) return TipoDispositivo.celular;
    if (largura < 900) return TipoDispositivo.tablet;
    return TipoDispositivo.desktop;
  }

  String _nomeDispositivo(TipoDispositivo tipo) {
    switch (tipo) {
      case TipoDispositivo.celular:
        return 'Celular';
      case TipoDispositivo.tablet:
        return 'Tablet';
      case TipoDispositivo.desktop:
        return 'Desktop';
    }
  }

  @override
  Widget build(BuildContext context) {
    // MediaQuery: usado para obter a largura total da tela.
    final larguraTela = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: SafeArea(
        // LayoutBuilder: usado para decidir o layout com base no
        // espaço disponível (constraints) na própria árvore de widgets.
        child: LayoutBuilder(
          builder: (context, constraints) {
            final largura = constraints.maxWidth;
            final dispositivo = _identificarDispositivo(largura);

            // Regra 1: no celular mostra só as 4 primeiras cidades.
            final cidadesExibidas = dispositivo == TipoDispositivo.celular
                ? listaCidades.take(4).toList()
                : listaCidades;

            final cidadeDestaque =
                listaCidades.firstWhere((c) => c.destaque, orElse: () => listaCidades.first);

            int colunas;
            switch (dispositivo) {
              case TipoDispositivo.celular:
                colunas = 1;
                break;
              case TipoDispositivo.tablet:
                colunas = 2;
                break;
              case TipoDispositivo.desktop:
                colunas = 3;
                break;
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Banner(),
                  const SizedBox(height: 16),
                  _Categorias(),
                  const SizedBox(height: 12),

                  // Regra 2: informações de largura e dispositivo.
                  _InfoTela(
                    largura: larguraTela,
                    dispositivo: _nomeDispositivo(dispositivo),
                  ),
                  const SizedBox(height: 16),

                  // Desafio 5: card "Cidade em destaque" só no celular.
                  if (dispositivo == TipoDispositivo.celular) ...[
                    _CidadeDestaque(cidade: cidadeDestaque),
                    const SizedBox(height: 16),
                  ],

                  // Regra 4: botão exclusivo do tablet.
                  if (dispositivo == TipoDispositivo.tablet) ...[
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.calendar_month),
                        label: const Text('Ver previsão para 7 dias'),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],

                  // Layout principal: cidades + painel.
                  // Desktop: lado a lado. Celular/Tablet: empilhado.
                  if (dispositivo == TipoDispositivo.desktop)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 3,
                          child: AreaCidades(
                            cidades: cidadesExibidas,
                            colunas: colunas,
                          ),
                        ),
                        const SizedBox(width: 16),
                        const Expanded(
                          flex: 1,
                          child: PainelInformacoes(),
                        ),
                      ],
                    )
                  else
                    Column(
                      children: [
                        AreaCidades(
                          cidades: cidadesExibidas,
                          colunas: colunas,
                        ),
                        const SizedBox(height: 16),
                        const PainelInformacoes(),
                      ],
                    ),

                  // Regra 3: mensagem extra apenas no desktop.
                  if (dispositivo == TipoDispositivo.desktop) ...[
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.green.shade200),
                      ),
                      child: const Text(
                        '🌎 Dados climáticos atualizados em tempo real.',
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],

                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Banner principal do topo do app.
/// Usa Container + AspectRatio + FittedBox, conforme exigido.
class _Banner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.orange.shade400, Colors.deepOrange.shade300],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: AspectRatio(
        aspectRatio: 16 / 5,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  '☀️ Clima Agora',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Confira as condições do tempo em diversas cidades.',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Lista de categorias usando Wrap.
class _Categorias extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: listaCategorias.map((categoria) {
        return Chip(
          label: Text(categoria),
          backgroundColor: Colors.blue.shade50,
          side: BorderSide(color: Colors.blue.shade100),
        );
      }).toList(),
    );
  }
}

/// Texto informativo: largura atual e tipo de dispositivo (Regra 2).
class _InfoTela extends StatelessWidget {
  final double largura;
  final String dispositivo;

  const _InfoTela({required this.largura, required this.dispositivo});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        'Largura atual: ${largura.toStringAsFixed(0)} px   |   Dispositivo: $dispositivo',
        style: TextStyle(color: Colors.grey.shade800, fontWeight: FontWeight.w500),
      ),
    );
  }
}

/// Desafio 5: card "Cidade em destaque" exibido apenas no celular.
class _CidadeDestaque extends StatelessWidget {
  final CidadeClima cidade;

  const _CidadeDestaque({required this.cidade});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Colors.orange.shade50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Row(
          children: [
            Icon(cidade.icone, size: 32, color: Colors.orange.shade800),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Cidade em destaque',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  Text(
                    '${cidade.nome} • ${cidade.temperaturaFormatada} • ${cidade.condicao}',
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
