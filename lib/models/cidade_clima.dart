import 'package:flutter/material.dart';

/// Model que representa os dados de clima de uma cidade.
class CidadeClima {
  final String nome;
  final double temperatura;
  final String condicao;
  final IconData icone;
  final String? imagemUrl; // Desafio 2: imagem da cidade (Image.network)
  final bool destaque; // usada para a "Cidade em destaque" (Desafio 5)

  const CidadeClima({
    required this.nome,
    required this.temperatura,
    required this.condicao,
    required this.icone,
    this.imagemUrl,
    this.destaque = false,
  });

  String get temperaturaFormatada => '${temperatura.toStringAsFixed(0)}°C';
}

/// Lista fictícia de cidades exibidas no app.
/// Desafio 1: foram adicionadas 4 cidades extras (total de 10 cidades).
final List<CidadeClima> listaCidades = [
  const CidadeClima(
    nome: 'Belo Horizonte',
    temperatura: 28,
    condicao: 'Ensolarado',
    icone: Icons.wb_sunny,
    imagemUrl:
        'https://images.unsplash.com/photo-1543059080-f9b1272213d5?w=400',
    destaque: true,
  ),
  const CidadeClima(
    nome: 'Curitiba',
    temperatura: 17,
    condicao: 'Chuvoso',
    icone: Icons.beach_access,
    imagemUrl:
        'https://images.unsplash.com/photo-1495902200260-7e34de0d1c2e?w=400',
  ),
  const CidadeClima(
    nome: 'São Paulo',
    temperatura: 22,
    condicao: 'Nublado',
    icone: Icons.cloud,
    imagemUrl:
        'https://images.unsplash.com/photo-1543059080-f9b1272213d5?w=400',
  ),
  const CidadeClima(
    nome: 'Rio de Janeiro',
    temperatura: 31,
    condicao: 'Quente',
    icone: Icons.whatshot,
    imagemUrl:
        'https://images.unsplash.com/photo-1483729558449-99ef09a8c325?w=400',
  ),
  const CidadeClima(
    nome: 'Porto Alegre',
    temperatura: 19,
    condicao: 'Frio',
    icone: Icons.ac_unit,
    imagemUrl:
        'https://images.unsplash.com/photo-1486611368124-f132e9379b50?w=400',
  ),
  const CidadeClima(
    nome: 'Salvador',
    temperatura: 29,
    condicao: 'Ensolarado',
    icone: Icons.wb_sunny,
    imagemUrl:
        'https://images.unsplash.com/photo-1591128859352-bcef4d33b51c?w=400',
  ),
  // ---- Desafio 1: cidades extras ----
  const CidadeClima(
    nome: 'Recife',
    temperatura: 27,
    condicao: 'Vento Forte',
    icone: Icons.air,
    imagemUrl:
        'https://images.unsplash.com/photo-1593786267810-26c1a5e54b5d?w=400',
  ),
  const CidadeClima(
    nome: 'Fortaleza',
    temperatura: 30,
    condicao: 'Quente',
    icone: Icons.whatshot,
    imagemUrl:
        'https://images.unsplash.com/photo-1518639192441-8fce0a366e2e?w=400',
  ),
  const CidadeClima(
    nome: 'Brasília',
    temperatura: 24,
    condicao: 'Nublado',
    icone: Icons.cloud,
    imagemUrl:
        'https://images.unsplash.com/photo-1518770660439-4636190af475?w=400',
  ),
  const CidadeClima(
    nome: 'Manaus',
    temperatura: 33,
    condicao: 'Tempestade',
    icone: Icons.thunderstorm,
    imagemUrl:
        'https://images.unsplash.com/photo-1500674425229-f692875b0ab7?w=400',
  ),
];

/// Categorias exibidas no Wrap.
/// Desafio 4: categoria extra "Tempestade".
const List<String> listaCategorias = [
  'Ensolarado',
  'Chuvoso',
  'Frio',
  'Quente',
  'Nublado',
  'Vento Forte',
  'Tempestade',
];
