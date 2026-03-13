import 'dart:math';
import 'dart:io';

void main() {
  print("========================");
  print("===== HANGMAN GAME =====");
  print("========================");

  int vidas = 6;

  // Lista de palavras
  List<String> palavras = [
    'palmeiras',
    'videogames',
    'flor',
    'italia',
    'programar'
  ];

  // Sorteia palavra
  String palavraSorteada =
      palavras[Random().nextInt(palavras.length)];

  // Lista que guarda as letras descobertas
  List<String> letrasDescobertas =
      List.filled(palavraSorteada.length, "_");

  // Lista de erros
  List<String> letrasErradas = [];

  while (vidas > 0 && letrasDescobertas.contains("_")) {

    desenharForca(vidas);

    print("\nPalavra: ${letrasDescobertas.join(" ")}");
    print("Letras erradas: ${letrasErradas.join(" ")}");

    stdout.write("\nDigite uma letra: ");

    String? entrada = stdin.readLineSync();

    if (entrada == null || entrada.isEmpty) {
      print("Digite uma letra válida!");
      continue;
    }

    String letra = entrada[0].toLowerCase();

    // evita repetir letras
    if (letrasDescobertas.contains(letra) ||
        letrasErradas.contains(letra)) {
      print("Você já tentou essa letra.");
      continue;
    }

    bool acertou = false;

    for (int i = 0; i < palavraSorteada.length; i++) {
      if (palavraSorteada[i] == letra) {
        letrasDescobertas[i] = letra;
        acertou = true;
      }
    }

    if (!acertou) {
      letrasErradas.add(letra);
      vidas--;
      print("Letra incorreta!");
    }
  }

  // Resultado final
  if (!letrasDescobertas.contains("_")) {
    print("\n🎉 Parabéns! Você acertou: $palavraSorteada");
  } else {
    desenharForca(0);
    print("\n💀 Game Over! A palavra era: $palavraSorteada");
  }
}

void desenharForca(int vidas) {
  switch (vidas) {

    case 6:
      print("");
      break;

    case 5:
      print("""
  O
""");
      break;

    case 4:
      print("""
  O
  |
""");
      break;

    case 3:
      print("""
  O
 /|
""");
      break;

    case 2:
      print("""
  O
 /|\\
""");
      break;

    case 1:
      print("""
  O
 /|\\
 /
""");
      break;

    case 0:
      print("""
  O
 /|\\
 / \\
""");
      break;
  }
}