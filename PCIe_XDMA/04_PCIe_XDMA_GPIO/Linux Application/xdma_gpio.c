// KU5P, XDMA user BAR (64 KiB), Linux x86-64.
// CH1 = all outputs, CH2 = all inputs, both 32 bits.
// Verify GPIO_BASE is the GPIO offset relative to the AXI translation base.
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>

#ifndef DEVICE
#define DEVICE "/dev/xdma0_user" 
//xdma0_control : read and write registers in XDMA control
//xdma0_user : read and write registers in AXI GPIO
//xdma0_h2c_0: write data to FPGA from host
//xdma0_c2h_0: read data from FPGA to host
//xdma0_events_0: User interrupt
#endif
#define GPIO_BASE  0x0000u
#define BAR_SIZE   0x10000u // 64 KiB
#define GPIO_DATA  0x00u // GPIO channel 1 data register
#define GPIO2_DATA 0x08u // GPIO channel 2 data register

_Static_assert(GPIO_BASE % 4 == 0 && GPIO_BASE <= BAR_SIZE - 12,
               "Invalid GPIO offset"); // GPIO_BASE must be 4-byte aligned and leave room for 3 registers.

int main(int argc, char **argv)
{
    int check = argc == 2 && strcmp(argv[1], "--loopback") == 0;
    if (argc > 1 && !check) {
        fprintf(stderr, "Usage: %s [--loopback]\n", argv[0]);
        return 1;
    } 

    // Open the user BAR through the XDMA driver.
    int fd = open(DEVICE, O_RDWR | O_SYNC);
    if (fd < 0) {
        perror(DEVICE);
        return 1;
    }

    // Map BAR0 into this process. Offsets below are in bytes.
    void *bar = mmap(NULL, BAR_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
    if (bar == MAP_FAILED) {
        perror("mmap");
        close(fd);
        return 1;
    }
    volatile uint32_t *gpio = (volatile uint32_t *)((char *)bar + GPIO_BASE);
    const uint32_t pattern = 0x12345678u;
    int status = 0;

    // Issue one 32-bit write. The output remains set after exit.
    gpio[GPIO_DATA / 4] = pattern;
    printf("CH1 write issued: 0x%08X\n", pattern);

    // Only use this check if gpio_io_o is wired to gpio2_io_i.
    if (check) {
        uint32_t value = gpio[GPIO2_DATA / 4];
        printf("CH2 read:         0x%08X\n", value);
        status = value == pattern ? 0 : 2;
        puts(status == 0 ? "Loopback PASS" : "Loopback FAIL");
    }
    munmap(bar, BAR_SIZE);
    close(fd);
    return status;
}
