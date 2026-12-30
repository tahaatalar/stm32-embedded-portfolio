/*
 * Non-blocking LED blink for the Arduino Uno R3 (ATmega328P)
 *
 * Uses millis() instead of delay(), so loop() stays free for other work
 * such as reading sensors.
 */
const uint8_t LED_PIN = LED_BUILTIN;          // Digital pin 13 on the Uno
const unsigned long BLINK_INTERVAL_MS = 500;

unsigned long lastToggle = 0;
bool ledOn = false;

void setup() {
  pinMode(LED_PIN, OUTPUT);
}

void loop() {
  const unsigned long now = millis();

  // Unsigned subtraction stays correct when millis() overflows (about 50 days).
  if (now - lastToggle >= BLINK_INTERVAL_MS) {
    lastToggle = now;
    ledOn = !ledOn;
    digitalWrite(LED_PIN, ledOn ? HIGH : LOW);
  }
}
