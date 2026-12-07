#include <Servo.h>
Servo servo2;
Servo servo3;

int sensorPin = A1;
//int sensorPin = A2;
int sensorValue = 0;

#define HC05 Serial1

void setup() {
  servo2.attach(2, 500 , 2500);
  delay(62.5);

  servo3.attach(3, 500 , 2500);
  delay(62.5);

  Serial.begin(9600);
  HC05.begin(9600);
}

void loop() {
  // put your main code here, to run repeatedly:
  sensorValue = analogRead(sensorPin);
  Serial.println(sensorValue);

  if (sensorValue >= 800) 
  {
    servo2.write(180);
    servo3.write(0);
    delay(200);
  } else if (sensorValue > 150 && sensorValue < 800) 
  {
    servo2.write(0);
    servo3.write(180);
    delay(200);
  } else
  {
    servo2.write(90);
    servo3.write(90);
    delay(200);
  }
}
