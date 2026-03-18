import 'dart:io';

class Ponto {
  int x;
  int y;

  Ponto(this.x, this.y);
}

Ponto lerPosicao(int tamanho) {
  while (true) {
    print("Digite a posição (ex: A5):");
    String? entrada = stdin.readLineSync();

    if (entrada == null || entrada.length < 2) {
      print("entrada inválida, tente novamente.");
      continue;
    }

    entrada = entrada.toUpperCase();

    String letra = entrada[0];
    String numeroStr = entrada.substring(1);

    int x = letra.codeUnitAt(0) - 65;
    int? y = int.tryParse(numeroStr);

    if (y == null) {
      print("digite um numero e uma letra que existam no tabuleiro.");
      continue;
    }

    y = y - 1;

    if (x < 0 || x >= tamanho || y < 0 || y >= tamanho) {
      print("essa posição não existe, tente novamente.");
      continue;
    }

    return Ponto(x, y);
  }
}

void main() {
  int tamanho = 16;

  List<List<String>> tabuleiro = List.generate(
    tamanho,
    (_) => List.generate(tamanho, (_) => "#"),
  );

  print("=== ★ POSICIONAMENTO DOS NAVIOS ★ ===");

  print("\nTime rosa, escolha onde posicionar seu navio:");
  Ponto navioTimerosa = lerPosicao(tamanho);

  // limpar tela (simples)
  print("\n" * 50);

  print("Time roxo, escolha onde posicionar seu navio:");
  Ponto navioTimeroxo;

  while (true) {
    navioTimeroxo = lerPosicao(tamanho);

    // impedir mesma posição
    if (navioTimeroxo.x == navioTimerosa.x &&
        navioTimeroxo.y == navioTimerosa.y) {
      print("essa posição já foi escolhida, tente novamente ou resete o jogo.");
    } else {
      break;
    }
  }

  print("\n" * 50);

  int pontosTime1 = 0;
  int pontosTime2 = 0;

  bool jogo = true;

  while (jogo) {
    print("\nTabuleiro:");

    // topo com números
    stdout.write("    ");
    for (int j = 0; j < tamanho; j++) {
      stdout.write((j + 1).toString().padLeft(2) + " ");
    }
    print("");

    // letras na lateral
    for (int i = 0; i < tamanho; i++) {
      String letra = String.fromCharCode(65 + i);
      stdout.write("$letra   ");

      for (int j = 0; j < tamanho; j++) {
        stdout.write(tabuleiro[i][j] + "  ");
      }
      print("");
    }

    print("\nAtacar posição (ex: B7):");
    Ponto ataque = lerPosicao(tamanho);

    int x = ataque.x;
    int y = ataque.y;

    if (x == navioTimerosa.x && y == navioTimerosa.y) {
      print("acertou o navio do time rosa, ebaaa!");
      tabuleiro[x][y] = "X";
      pontosTime2++;
      jogo = false;
    } else if (x == navioTimeroxo.x && y == navioTimeroxo.y) {
      print("acertou o navio do time roxo, ebaaa!");
      tabuleiro[x][y] = "X";
      pontosTime1++;
      jogo = false;
    } else {
      print("tente novamente!");
      tabuleiro[x][y] = "O";
    }
  }

  print("\nPlacar final:");
  print("Time rosa: $pontosTime1");
  print("Time roxo: $pontosTime2");
}

