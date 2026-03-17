import 'dart:io';

class Ponto {
  int x;
  int y;

  Ponto(this.x, this.y);
}

void main() {
  int tamanho = 16;

  // matriz 16x16
  List<List<String>> tabuleiro = List.generate(
    tamanho,
    (_) => List.generate(tamanho, (_) => "#"),
  );

  // navios
  Ponto navioTime1 = Ponto(3, 5);
  Ponto navioTime2 = Ponto(10, 8);

  int pontosTime1 = 0;
  int pontosTime2 = 0;

  bool jogo = true;

  while (jogo) {
    // mostrar tabuleiro
    print("\nTabuleiro:");
    for (int i = 0; i < tamanho; i++) {
      for (int j = 0; j < tamanho; j++) {
        stdout.write(tabuleiro[i][j] + " ");
      }
      print("");
    }

    print("\nDigite X (0-15):");
    int x = int.parse(stdin.readLineSync()!);

    print("Digite Y (0-15):");
    int y = int.parse(stdin.readLineSync()!);

    if (x == navioTime1.x && y == navioTime1.y) {
      print("Acertou o navio do time 1!");
      tabuleiro[x][y] = "X";
      pontosTime2++;
      jogo = false;
    } else if (x == navioTime2.x && y == navioTime2.y) {
      print("Acertou o navio do time 2!");
      tabuleiro[x][y] = "X";
      pontosTime1++;
      jogo = false;
    } else {
      print("tome que tome");
      tabuleiro[x][y] = "O";
    }
  }

  print("\nPlacar final:");
  print("Time 1: $pontosTime1");
  print("Time 2: $pontosTime2");
}
