// Linux x86-64, XDMA user BAR0, dual 32-bit AXI GPIO at offset zero.
// Run with the Part 06 bitstream and no other events_0 reader.
#define _POSIX_C_SOURCE 200809L
#include <errno.h>
#include <fcntl.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <sys/mman.h>
#include <unistd.h>

enum { CONTROL = 0x00/4, STATUS = 0x08/4 };
enum { START = 1, CLEAR = 2, PENDING = 2, ACK_SEEN = 4 };
static void timeout_handler(int sig) { (void)sig; }

int main(void)
{
    int user = open("/dev/xdma0_user", O_RDWR | O_SYNC);
    if (user < 0) { perror("xdma0_user"); return 1; }
    int events = open("/dev/xdma0_events_0", O_RDONLY);
    if (events < 0) { perror("xdma0_events_0"); close(user); return 1; }
    volatile uint32_t *gpio = mmap(NULL, 4096, PROT_READ | PROT_WRITE,
                                   MAP_SHARED, user, 0);
    if (gpio == MAP_FAILED) {
        perror("mmap"); close(events); close(user); return 1;
    }

    int rc = 1;
    struct sigaction sa = {0};
    sa.sa_handler = timeout_handler; // Interrupt a blocked read after 3 seconds.
    sigemptyset(&sa.sa_mask);
    if (sigaction(SIGALRM, &sa, NULL)) { perror("sigaction"); goto out; }

    gpio[CONTROL] = 0;
    uint32_t initial = gpio[STATUS]; // Flush posted write and check idle.
    if (initial != 0) {
        fprintf(stderr, "Expected idle, got 0x%08X. Check/reset timer.\n", initial);
        goto out;
    }

    puts("START: waiting for XDMA user interrupt 0...");
    gpio[CONTROL] = START;
    uint32_t event = 0;
    alarm(3);
    ssize_t n = read(events, &event, sizeof event);
    int saved = errno;
    alarm(0);

    uint32_t status = gpio[STATUS];
    printf("event=%u status=0x%08X\n", event, status);
    if (n < 0) {
        if (saved == EINTR) fputs("Event wait timed out or interrupted\n", stderr);
        else { errno = saved; perror("read events_0"); }
    } else if (n != 4 || event == 0 || status != (PENDING | ACK_SEEN)) {
        fputs("Unexpected event or status. Check ILA and MSI mode.\n", stderr);
    } else {
        rc = 0;
    }

    // Clear the interrupt source, then deassert CLEAR to rearm the timer.
    gpio[CONTROL] = CLEAR;
    uint32_t after = gpio[STATUS];
    gpio[CONTROL] = 0;
    printf("after CLEAR=0x%08X\n", after);
    if (after != 0 || gpio[STATUS] != 0) rc = 1;
    if (!rc) puts("USER IRQ PASS");
out:
    munmap((void *)gpio, 4096);
    close(events);
    close(user);
    return rc;
}
