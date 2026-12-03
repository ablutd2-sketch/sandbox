#include <stdio.h>
#include <stdint.h>

#define PERM_READ    (1 << 0) // 0001 (1)
#define PERM_WRITE   (1 << 1) // 0010 (2)
#define PERM_EXEC    (1 << 2) // 0100 (4)
#define PERM_ADMIN   (1 << 3) // 1000 (8)

void print_permissions(uint8_t mask) {
    printf("Maska [%u]: READ=%s | WRITE=%s | EXEC=%s | ADMIN=%s\n",
        mask,
        (mask & PERM_READ)  ? "TAK" : "NIE",
        (mask & PERM_WRITE) ? "TAK" : "NIE",
        (mask & PERM_EXEC)  ? "TAK" : "NIE",
        (mask & PERM_ADMIN) ? "TAK" : "NIE"
    );
}

int main(void) {
    uint8_t userPerms = PERM_READ | PERM_WRITE; // Nadajemy odczyt i zapis
    print_permissions(userPerms);

    userPerms |= PERM_EXEC;   // Dodajemy uruchamianie
    userPerms &= ~PERM_WRITE; // Odbieramy zapis
    print_permissions(userPerms);

    return 0;
}
