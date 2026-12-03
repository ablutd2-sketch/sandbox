#include <stdio.h>
#include <stdint.h>
#include <stddef.h>

// Prosta funkcja obliczajaca 32-bitowa sume kontrolna dla bufora bajtow
uint32_t compute_checksum(const uint8_t *data, size_t length) {
    uint32_t hash = 2166136261u; // FNV-1a offset basis
    for (size_t i = 0; i < length; i++) {
        hash ^= data[i];
        hash *= 16777619u;       // FNV prime
    }
    return hash;
}

int main(void) {
    const char *packet = "SANDBOX_PACKET_V1";
    uint32_t sum = compute_checksum((const uint8_t *)packet, 17);

    printf("Pakiet: %s\n", packet);
    printf("Suma kontrolna (HEX): 0x%08X\n", sum);
    return 0;
}
