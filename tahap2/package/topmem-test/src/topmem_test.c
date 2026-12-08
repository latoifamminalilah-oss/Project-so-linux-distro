#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define PROC_PATH "/proc/topmem_rescue"
#define EXPECTED_TOKEN "Kelompok1-IK25A-001"

int main(void)
{
    FILE *fp;
    char line[512];
    int token_found = 0;

    printf("\033[1;36m[DIAGNOSTIK] Membaca antarmuka kernel %s...\033[0m\n", PROC_PATH);

    fp = fopen(PROC_PATH, "r");
    if (!fp) {
        fprintf(stderr, "\033[1;31m[GAGAL] Tidak dapat membuka %s! Pastikan modul topmem_proc.ko sudah dimuat (insmod).\033[0m\n", PROC_PATH);
        return 1;
    }

    while (fgets(line, sizeof(line), fp)) {
        printf("%s", line);
        if (strstr(line, EXPECTED_TOKEN) != NULL) {
            token_found = 1;
        }
    }
    fclose(fp);

    if (token_found) {
        printf("\033[1;32m[VERIFIKASI OK] Token kelompok '%s' terdeteksi valid di output kernel.\033[0m\n", EXPECTED_TOKEN);
        return 0;
    } else {
        fprintf(stderr, "\033[1;33m[PERINGATAN] Token '%s' tidak ditemukan!\033[0m\n", EXPECTED_TOKEN);
        return 2;
    }
}
