// Part 05 - KU5P XDMA AXI4-Stream loopback, Linux x86-64.
// M_AXIS_H2C_0 -> AXIS FIFO (TDATA, TKEEP, TLAST) -> S_AXIS_C2H_0
// Build: gcc -std=c11 -Wall -Wextra -O2 -pthread xdma_loopback.c -o xdma_loopback
// Run:   sudo ./xdma_loopback
#define _POSIX_C_SOURCE 200809L
#include <errno.h>
#include <fcntl.h>
#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <time.h>
#include <unistd.h>

#ifndef H2C_DEVICE
#define H2C_DEVICE "/dev/xdma0_h2c_0"
#endif
#ifndef C2H_DEVICE
#define C2H_DEVICE "/dev/xdma0_c2h_0"
#endif

#define SIZE_BYTES 4096
#define BEAT_BYTES 16  // 128-bit AXI4-Stream
_Static_assert(SIZE_BYTES % BEAT_BYTES == 0, "Use full AXIS beats");

// Page-aligned host buffers. The XDMA driver manages the DMA descriptors.
_Alignas(4096) static uint8_t tx[SIZE_BYTES];
_Alignas(4096) static uint8_t rx[SIZE_BYTES];

struct receiver {
    int fd;
    ssize_t count;
    int error;
};

// read() may block until the FIFO delivers data. Run it in a separate thread.
static void *receive(void *arg)
{
    struct receiver *r = arg;
    r->count = read(r->fd, rx, sizeof rx);
    if (r->count < 0)
        r->error = errno;
    return NULL;
}

// A short transfer is a failed test. Do not start another DMA packet.
static int full_transfer(const char *name, ssize_t count, int error)
{
    if (count < 0)
        fprintf(stderr, "%s: %s\n", name, strerror(error));
    else
        printf("%s: %zd / %d bytes\n", name, count, SIZE_BYTES);
    return count == SIZE_BYTES;
}

int main(void)
{
    // Pattern: 00 01 ... FE FF, repeated 16 times.
    for (size_t i = 0; i < sizeof tx; ++i)
        tx[i] = (uint8_t)i;

    int h2c = open(H2C_DEVICE, O_WRONLY);
    if (h2c < 0) {
        perror(H2C_DEVICE);
        return 1;
    }
    struct receiver r = { .fd = open(C2H_DEVICE, O_RDONLY) };
    if (r.fd < 0) {
        perror(C2H_DEVICE);
        close(h2c);
        return 1;
    }

    printf("AXIS: %d bytes, %d full beats\n", SIZE_BYTES, SIZE_BYTES / BEAT_BYTES);
    puts("Starting C2H reader, then H2C writer...");
    fflush(stdout);
    pthread_t reader;
    int err = pthread_create(&reader, NULL, receive, &r);
    if (err) {
        fprintf(stderr, "pthread_create: %s\n", strerror(err));
        close(r.fd);
        close(h2c);
        return 1;
    }

    // Give the reader a head start. This delay does not confirm DMA readiness.
    const struct timespec delay = { .tv_nsec = 100000000L }; // 100 ms
    nanosleep(&delay, NULL);
    ssize_t sent = write(h2c, tx, sizeof tx);
    int tx_error = sent < 0 ? errno : 0;
    int tx_ok = full_transfer("H2C", sent, tx_error);
    fflush(stdout);

    // Wait for the receive buffer before reading it. XDMA handles I/O timeouts.
    err = pthread_join(reader, NULL);
    if (err) {
        fprintf(stderr, "pthread_join: %s\n", strerror(err));
        return 1;
    }
    close(h2c);
    close(r.fd);
    int rx_ok = full_transfer("C2H", r.count, r.error);
    if (!tx_ok || !rx_ok)
        return 1;

    // Check every byte. Beat and byte indices start at zero.
    for (size_t i = 0; i < sizeof tx; ++i) {
        if (tx[i] != rx[i]) {
            fprintf(stderr, "FAIL at byte %zu (beat %zu, lane %zu): "
                    "TX=0x%02X RX=0x%02X\n", i, i / BEAT_BYTES,
                    i % BEAT_BYTES, (unsigned)tx[i], (unsigned)rx[i]);
            return 2;
        }
    }
    puts("DMA LOOPBACK PASS");
    return 0;
}
