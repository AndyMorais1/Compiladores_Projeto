void test_controlo(int valor) {
    if (valor > 10) {
        valor = 10;
    } else {
        valor = 0;
    }

    switch (valor) {
        case 1:
            return 100;
            break;
        case 2:
            return 200;
            break;
        default:
            return 0;
    }
}
