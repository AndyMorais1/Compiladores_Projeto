void test_ciclos() {
    int i;
    int total = 0;

    for (i = 0; i < 10; i += 1) {
        total += i;
    }

    while (total > 0) {
        total -= 1;
    }

    do {
        total += 2;
    } while (total < 10);
}
