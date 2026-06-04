int main() {
    int a = 5;
    int b = 2;
    int c = a + b;
    volatile int* output_address = (int*) 0x00001000;
    *output_address = c;
    while(1);
    return 0;
}
