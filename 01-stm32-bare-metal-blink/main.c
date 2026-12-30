/*
 * Bare-metal LED blink for the NUCLEO-F446RE (STM32F446RE, ARM Cortex-M4)
 *
 * Toggles the on-board green LED LD2 (PA5) by writing to the peripheral
 * registers directly, without HAL or CMSIS headers.
 *
 * Addresses and bit positions: ST reference manual RM0390.
 */
#include <stdint.h>

#define RCC_BASE        0x40023800UL
#define GPIOA_BASE      0x40020000UL

#define RCC_AHB1ENR     (*(volatile uint32_t *)(RCC_BASE   + 0x30UL))
#define GPIOA_MODER     (*(volatile uint32_t *)(GPIOA_BASE + 0x00UL))
#define GPIOA_ODR       (*(volatile uint32_t *)(GPIOA_BASE + 0x14UL))

#define GPIOAEN         (1UL << 0)      /* RCC_AHB1ENR: GPIOA clock enable */
#define LED_PIN         5U              /* LD2 is wired to PA5 */

/* Rough software delay. Its real duration depends on clock and compiler flags. */
static void delay(uint32_t count)
{
    /* volatile keeps the compiler from optimising the empty loop away. */
    for (volatile uint32_t i = 0U; i < count; i++) {
    }
}

int main(void)
{
    /* 1. Give GPIOA a clock, then read back so the write has taken effect. */
    RCC_AHB1ENR |= GPIOAEN;
    (void)RCC_AHB1ENR;

    /* 2. Two MODER bits per pin: 01 = general purpose output. */
    GPIOA_MODER &= ~(3UL << (LED_PIN * 2U));
    GPIOA_MODER |=  (1UL << (LED_PIN * 2U));

    /* 3. Flip the output bit forever. */
    while (1) {
        GPIOA_ODR ^= (1UL << LED_PIN);
        delay(500000U);
    }
}
