#include <stdlib.h>
#include <stdio.h>
#include <unistd.h>

int main() {
    int seconds;

    printf("Insira o tempo em segundos: ");
    scanf("%d", &seconds);

    printf("Suspendendo o computador em %d segundos.", seconds);

    fflush(stdout);

    sleep(seconds);

    system("systemctl suspend");
    return EXIT_SUCCESS;
}
