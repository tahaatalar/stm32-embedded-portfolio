# STM32 & Embedded Systems Portfolio

Small, self-contained exercises in register-level C, Arduino, data structures and numerical methods, from my B.Sc. in Electrical and Electronics Engineering at Eskişehir Osmangazi University (ESOGÜ).

## Contents

| Folder | What it does | Platform |
| :--- | :--- | :--- |
| [`01-stm32-bare-metal-blink`](01-stm32-bare-metal-blink) | Blinks the on-board LED (PA5) by writing to `RCC_AHB1ENR`, `GPIOA_MODER` and `GPIOA_ODR` directly, without HAL | NUCLEO-F446RE, C |
| [`02-arduino-experiments`](02-arduino-experiments) | Non-blocking LED blink built on `millis()` | Arduino Uno R3, C++ |
| [`03-c-data-structures`](03-c-data-structures) | Singly linked list with `malloc` / `free` | C |
| [`04-matlab-numerical-methods`](04-matlab-numerical-methods) | Root finding, interpolation, regression, Taylor series and Simpson 3/8 integration | MATLAB / GNU Octave |
| [`05-cad-fusion-autocad`](05-cad-fusion-autocad) | Notes on my CAD work | Fusion 360, AutoCAD |

## Running the examples

**STM32:** create an empty C project for the STM32F446RE in STM32CubeIDE, replace `main.c` with the one here, then build and flash.

**Arduino:** open `blink.ino` in the Arduino IDE, select *Arduino Uno* and upload.

**C:**

```bash
gcc -Wall -Wextra -o linked_list 03-c-data-structures/linked_list.c
./linked_list          # 10 -> 20 -> 30 -> NULL
```

**Numerical methods:** run any script in MATLAB, or with GNU Octave:

```bash
octave-cli 04-matlab-numerical-methods/root_finding_methods.m
```

## Sample results

Roots of `f(x) = x² - 3x - 5` near `x = 4`, with a relative tolerance of 1e-5 %:

| Method | Root | Iterations |
| :--- | ---: | ---: |
| Bisection | 4.19258 | 23 |
| False position | 4.19258 | 9 |
| Secant | 4.19258 | 5 |
| Newton-Raphson | 4.19258 | 4 |

## Tools

STM32CubeIDE, Arduino IDE, MATLAB, Fusion 360, AutoCAD
