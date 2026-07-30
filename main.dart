import 'dart:convert';
import 'dart:io';

// 1. Criar classe IMC (Peso / Altura) com encapsulamento e validações
class PessoaIMC {
  String _nome;
  double _peso;
  double _altura;

  PessoaIMC(this._nome, this._peso, this._altura) {
    if (_peso <= 0 || _altura <= 0) {
      throw ArgumentError("Peso e altura devem ser maiores que zero.");
    }
  }

  // Getters e Setters
  String get nome => _nome;
  double get peso => _peso;
  double get altura => _altura;

  // 2. Calcular IMC
  double calcularIMC() {
    return _peso / (_altura * _altura);
  }

  // Retorna a classificação oficial do IMC
  String obterClassificacao() {
    double imc = calcularIMC();
    if (imc < 16) return "Magreza grave";
    if (imc < 17) return "Magreza moderada";
    if (imc < 18.5) return "Magreza leve";
    if (imc < 25) return "Saudável";
    if (imc < 30) return "Sobrepeso";
    if (imc < 35) return "Obesidade Grau I";
    if (imc < 40) return "Obesidade Grau II (severa)";
    return "Obesidade Grau III (mórbida)";
  }

  @override
  String toString() {
    return "Nome: $_nome | Peso: ${_peso}kg | Altura: ${_altura}m | IMC: ${calcularIMC().toStringAsFixed(2)} (${obterClassificacao()})";
  }
}

void main() {
  // Lista para armazenar os registros (Exibição em formato de lista)
  List<PessoaIMC> listaDeRegistros = [];
  
  print("=== CALCULADORA DE IMC PROFISSIONAL ===");

  while (true) {
    // 3. Ler dados no app de forma segura
    print("\nDigite o nome da pessoa (ou 'sair' para encerrar):");
    String? nome = stdin.readLineSync(encoding: utf8)?.trim();

    if (nome == null || nome.toLowerCase() == 'sair') {
      break;
    }

    if (nome.isEmpty) {
      print("❌ Erro: O nome não pode ser vazio.");
      continue;
    }

    double? peso;
    while (peso == null) {
      print("Digite o peso em kg (Ex: 70.5):");
      String? pesoInput = stdin.readLineSync();
      peso = double.tryParse(pesoInput ?? '');
      if (peso == null || peso <= 0) {
        print("❌ Entrada inválida. Digite um número positivo para o peso.");
        peso = null;
      }
    }

    double? altura;
    while (altura == null) {
      print("Digite a altura em metros (Ex: 1.75):");
      String? alturaInput = stdin.readLineSync();
      altura = double.tryParse(alturaInput ?? '');
      if (altura == null || altura <= 0) {
        print("❌ Entrada inválida. Digite um número positivo para a altura.");
        altura = null;
      }
    }

    // Criando objeto e adicionando à lista
    try {
      var novaPessoa = PessoaIMC(nome, peso, altura);
      listaDeRegistros.add(novaPessoa);
      print("✅ Registro adicionado com sucesso!");
    } catch (e) {
      print("❌ Erro ao criar registro: $e");
    }
  }

  // 4. Exibir em uma lista os resultados finais
  print("\n========================================");
  print("       HISTÓRICO / LISTA DE IMCs        ");
  print("========================================");
  
  if (listaDeRegistros.isEmpty) {
    print("Nenhum dado foi registrado.");
  } else {
    for (var i = 0; i < listaDeRegistros.length; i++) {
      print("${i + 1}. ${listaDeRegistros[i]}");
    }
  }
  print("========================================");
}
