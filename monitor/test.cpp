#include "memory.h"
int main() {
    const auto mem = parseMemory("MemAvailable:  12 kB\nCached: 8 kB\nMemTotal: 20 kB\n");
    if (!mem || mem->total != 20480 || mem->available != 12288) return 1;
    for (const auto &bad : {"", "MemTotal: 10 kB", "MemTotal: 0 kB\nMemAvailable: 0 kB",
                            "MemTotal: 10 kB\nMemAvailable: 11 kB",
                            "MemTotal: 9223372036854775807 kB\nMemAvailable: 1 kB",
                            "MemTotal: 10 B\nMemAvailable: 1 kB"})
        if (parseMemory(bad)) return 2;
    return 0;
}
