#include <stdio.h>
#include <stddef.h>

void to_uppercase_inplace(char *str) {
    for (size_t i = 0; str[i] != '\0'; i++) {
        if (str[i] >= 'a' && str[i] <= 'z') {
            str[i] = str[i] - ('a' - 'A');
        }
    }
}

void to_lowercase_inplace(char *str) {
    for (size_t i = 0; str[i] != '\0'; i++) {
        if (str[i] >= 'A' && str[i] <= 'Z') {
            str[i] = str[i] + ('a' - 'A');
        }
    }
}

int main(void) {
    char buffer[] = "Sandbox_Text_Module_2026";
    printf("Oryginal: %s\n", buffer);

    to_uppercase_inplace(buffer);
    printf("UPPER:    %s\n", buffer);

    to_lowercase_inplace(buffer);
    printf("lower:    %s\n", buffer);
    return 0;
}
