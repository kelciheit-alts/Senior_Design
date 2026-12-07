#include <Servo.h>
Servo servo2;

// define a string to store incoming data from serial buffer
String incomingData;

// logical variable to determine if the data that is in the terminal is new or old
bool newData = false;

// assign HC05 to be the name for calling the Serial1 built-in communication port
#define HC05 Serial1

void setup() {
  servo2.attach(2);
  delay(62.5);

  // setup 9600 baud communication 
  Serial.begin(9600);
  HC05.begin(9600);

  // print test message to terminal
  Serial.write("\Initialize Hand Operation:\n");
}

void loop() {
  if(HC05.available())
  {
   // if new data is avaliable read until new line and set flag:
   incomingData = HC05.readStringUntil('\n');
   newData = true;
   Serial.write("\Data\n");
  }

  if((incomingData.length() > 0) && (newData == true))
  {
    int n = incomingData.toInt();

    if (n == 1) 
    {  
    servo2.write(180);
    delay(200);

    delay(1000);

    servo2.write(0);
    delay(200);

    delay(1000);
    }
    // reset communication variables:
        n = 0;
        newData = false;
  }

  if(!HC05.available())
  {
    // repeatedly and periodically print a waiting message: 
    delay(125);
    Serial.println("\nWaiting for new positioning command.");
    delay(125);
  }
}
