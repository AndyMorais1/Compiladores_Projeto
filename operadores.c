int test_operadores(int a, int b) {
    int res;
    
    res = (a & b) | (a ^ b);
    res = a << 2;
    res = a >> 1;
    
    res = (a > b) ? a : b;
    
    res = a % b;
    
    return res;
}
