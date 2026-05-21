int soma(int a, int b) {
    return a + b;
}

void main() {
    int x = 10;
    int y = 20;
    int resultado;

    resultado = soma(x, y);

    if (resultado > 25) {
        resultado = resultado * 2;
    } else {
        resultado = 0;
    }

    while (x > 0) {
        x -= 1;
    }

    do {
        y += 1;
    } while (y < 30);

    for (int i = 0; i < 10; i = i + 1) {
        resultado += i;
    }

    switch (x) {
        case 0:
            x = 1;
            break;
        case 1:
            x = 2;
            break;
        default:
            x = -1;
    }
}
