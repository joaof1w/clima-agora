import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';
import 'cidade_card.dart';

/// Área responsável por exibir a grade de cidades.
/// Usa GridView.builder com número de colunas variável
/// conforme o tamanho da tela (definido pela tela_clima.dart).
class AreaCidades extends StatelessWidget {
  final List<CidadeClima> cidades;
  final int colunas;

  const AreaCidades({
    super.key,
    required this.cidades,
    required this.colunas,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: cidades.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: colunas,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 0.78,
      ),
      itemBuilder: (context, index) {
        return CidadeCard(cidade: cidades[index]);
      },
    );
  }
}
