#include <Servo.h>

Servo servo2;
Servo servo3;
Servo servo4;
Servo servo5;
Servo servo6;

int servoval2;
int servoval3;
int servoval4;
int servoval5;
int servoval6;

// define a string to store incoming data from serial buffer
String incomingData;

// logical variable to determine if the data that is in the terminal is new or old
bool newData = false;

int idealpressure;
int i;

int sensorPin1 = A1;
int sensorPin2 = A2;
int sensorPin3 = A3;
int sensorPin4 = A4;
int sensorPin5 = A5;

double averageValue = 0;
double sensorValue1 = 0;
double sensorValue2 = 0;
double sensorValue3 = 0;
double sensorValue4 = 0;
double sensorValue5 = 0;

// PID
double Kp = 1.75;
double Ki = 0.5;
double Kd = 0.2;
double cF = 0.01;
bool flag;

int error = 0;
int prev_error = 0;
int integral = 0;
int derivative =0;


// assign HC05 to be the name for calling the Serial1 built-in communication port
#define HC05 Serial1

void setup() {
  servo2.attach(2);
  delay(62.5);

  servo3.attach(3);
  delay(62.5);

  servo4.attach(5); // beware,there is a gap at 4 on arduino
  delay(62.5);

  servo5.attach(6);
  delay(62.5);

  servo6.attach(7);
  delay(62.5);

  // setup 9600 baud communication 
  Serial.begin(9600);
  HC05.begin(9600);

  servoval2 = 180;
  servoval3 = 180;
  servoval4 = 180;
  servoval5 = 0;
  servoval6 = 0;

  idealpressure = 0;
  i = 0;
  // print test message to terminal
  Serial.write("\Initialized Hand Operation:\n");
}

void loop() {
  if(HC05.available())
  {
   // if new data is avaliable read until new line and set flag:
   incomingData = HC05.readStringUntil('\n');
   newData = true;
   Serial.write("\Data\n");
  }

  // KEYBOARD DEBUG
  if (Serial.available()) {
    incomingData = Serial.readStringUntil('\n');
    newData = true;
  }
  if((incomingData.length() > 0) && (newData == true))
  {
    int n = incomingData.toInt(); // turns incoming data into integer
    
    switch (n) // command decoder: gesture selection + pressure
    {
      case 1: // Open
        Serial.println("\nCase 1.");
        Serial.print("\r");
        servoval2 = 180;
        servoval3 = 180;
        servoval4 = 180;
        servoval5 = 0;
        servoval6 = 0;
        flag = false;
        break;
      case 2: // Close 
        Serial.println("\nCase 2.");
        Serial.print("\r");
        //servoval2 = 0;
        //servoval3 = 0;
        //servoval4 = 0;
        //servoval5 = 180;
        //servoval6 = 180;
        flag = true;

        error = 0;
        prev_error = 0;
        integral = 0;
        derivative =0;
        break;
      case 3: // Pinch
        Serial.println("\nCase 3.");
        Serial.print("\r");
        servoval2 = 20;
        servoval3 = 20;
        servoval4 = 180;
        servoval5 = 0;
        servoval6 = 0;
        flag = false;
        break;
      case 4: // Grab
        Serial.println("\nCase 4.");
        Serial.print("\r");
        //servoval2 = 0;
        //servoval3 = 0;
        //servoval4 = 0;
        //servoval5 = 180;
        //servoval6 = 180;
        flag = true;

        error = 0;
        prev_error = 0;
        integral = 0;
        derivative =0;
        break;
      case 5: // Point
        Serial.println("\nCase 5.");
        Serial.print("\r");
        servoval2 = 20;
        servoval3 = 180;
        servoval4 = 20;
        servoval5 = 160;
        servoval6 = 160;
        flag = false;
        break;
      case 6: // Soft
        Serial.println("\nCase 6.");
        idealpressure = 100;
        break;
      case 7: // Gentle
        Serial.println("\nCase 7.");
        idealpressure = 200;
        break;
      case 8: // Medium
        Serial.println("\nCase 8.");
        idealpressure = 600;
        break;
      case 9: // Hard
        Serial.println("\nCase 9.");
        idealpressure = 1023;
        break;
      case 10: // Balloon
        Serial.println("\nCase 10.");
        idealpressure = 800;
        break;
      default: // Open
        Serial.println("\nCase default. (Open)");
        Serial.print("\r");
        servoval2 = 180;
        servoval3 = 180;
        servoval4 = 180;
        servoval5 = 0;
        servoval6 = 0;
        idealpressure = 0;
        break;
    }
    

    // reset communication variables:
        n = 0;
        newData = false;
  }
  else
  {
    // Reads the next instance of Sensor Values
    sensorValue1 = analogRead(sensorPin1);
    sensorValue2 = analogRead(sensorPin2);
    sensorValue3 = analogRead(sensorPin3);
    sensorValue4 = analogRead(sensorPin4) - 235; // bad reading for some reason so quick fix
    sensorValue5 = analogRead(sensorPin5);
    averageValue = (sensorValue1 + sensorValue2 + sensorValue3 + sensorValue4 + sensorValue5) / 5;
    //averageValue = (sensorValue1 + sensorValue2) / 2;

    Serial.print("sensor 1: ");
    Serial.println(sensorValue1);
    Serial.print("sensor 2: ");
    Serial.println(sensorValue2);
    Serial.print("sensor 3: ");
    Serial.println(sensorValue3);
    Serial.print("sensor 4: ");
    Serial.println(sensorValue4);
    Serial.print("sensor 5: ");
    Serial.println(sensorValue5);
    Serial.print("\r\r\r\r\r\r\r");
    // TODO:
    // - add a function to make changes quicker
    // - stop changing 'i' value if within idealpressure threshold
    // - reintroduce (|| sensorValue3 || sensorValue4 || sensorValue5)

    // PID
    if (flag) 
    {
      error = sensorValue1 - idealpressure;
      integral = integral + error;
      derivative = (error - prev_error);
      prev_error = error;
      servoval2 += cF*((Kp * error) + (Ki * integral) + (Kd * derivative));
      //servoval2 += Kp*(sensorValue1 - idealpressure);
      if (servoval2 > 180) servoval2 = 180; if (servoval2 < 0) servoval2 = 0;
      Serial.print("error:  ");
      Serial.println((idealpressure - sensorValue1));
    }
    

    
    //if ((sensorValue1 || sensorValue2) >= idealpressure)
    //{ // releases motor angles
    //  i = i + 1;
    //  servoval2 = servoval2 - i;
    //  servoval3 = servoval3 + i;
    //  servoval4 = servoval4 - i;
    //  servoval5 = servoval5 - i;
    //  servoval6 = servoval6 - i;
    //} 
    //else
    //{ // clamps motor angles
    //  i = i - 1;
    //  servoval2 = servoval2 + i;
    //  servoval3 = servoval3 - i;
    //  servoval4 = servoval4 + i;
    //  servoval5 = servoval5 + i;
    //  servoval6 = servoval6 + i;
    //}
    servo2.write(servoval2);
    servo3.write(servoval3);
    servo4.write(servoval4);
    servo5.write(servoval5);
    servo6.write(servoval6);
  }

  if(!HC05.available())
  {
    // repeatedly and periodically print a waiting message: 
    Serial.println("\nWaiting for new positioning command.");
    delay(25); //125
  }
}
