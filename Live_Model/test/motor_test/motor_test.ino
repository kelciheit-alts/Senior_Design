#include <Servo.h>
Servo servo2;

void setup() {
  servo2.attach(2, 500, 2500);
  
  delay(62.5);
}

void loop() {
  servo2.write(180); 
  delay(200);

  delay(1000);

  servo2.write(0);
  delay(200);

  delay(1000);
}
