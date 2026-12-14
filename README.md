# STM32 & Embedded Systems Portfolio

Embedded systems, low-level C programming, hardware experiments, and engineering computation studies developed during my B.Sc. in Electrical and Electronics Engineering at Eskişehir Osmangazi University (ESOGÜ).

## Repository Structure

| Folder | Description | Platform / Language |
| :--- | :--- | :--- |
| `01-stm32-bare-metal-blink/` | Register-level PA5 (LD2) LED toggle via `RCC_AHB1ENR`, `GPIOA_MODER`, and `GPIOA_ODR` | STM32 NUCLEO-F446RE / C |
| `02-arduino-experiments/` | ATmega328P digital I/O, pin anatomy, and breadboard sensor integration notes (HC-SR04, DHT11, 16x2 LCD, DS3231 RTC, Relay, HC-05) | Arduino Uno R3 / C++ |
| `03-c-data-structures/` | Dynamic memory management (`malloc`/`free`) and singly linked list implementation | C |
| `04-matlab-numerical-methods/` | Regression (exponential, power, saturation, multiple, polynomial), Newton/Lagrange interpolation, root-finding (Bisection, False-Position, Newton-Raphson, Secant, Fixed-Point), Taylor series, and Simpson 3/8 integration | MATLAB |
| `05-cad-fusion-autocad/` | 3D-printable STL parts and technical CAD studies | Fusion 360 / AutoCAD |

## Hardware & Tools
- **Microcontrollers:** STM32 NUCLEO-F446RE (ARM Cortex-M4), Arduino Uno R3 (ATmega328P)
- **IDEs & Languages:** STM32CubeIDE, Arduino IDE, C, MATLAB
- **CAD & Design:** Autodesk Fusion 360, AutoCAD
- **Measurement & Lab:** Multimeter circuit continuity/voltage debugging, 3.3V vs. 5V logic level & 5V-tolerant (FT) pin verification

## Unmanned Ground Vehicle (UGV / İKA) Propulsion Study
As part of our student UGV research group, I worked on drivetrain and actuation trade-offs:
- Brushed DC vs. Brushless DC (BLDC) motor torque-speed characteristics
- Gearbox/reducer torque multiplication and mechanical efficiency calculations
- Chain-drive vs. hub-motor comparison for chassis packaging and weight distribution
