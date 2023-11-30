//Micah Millers Code 
int vert = 6;
int hori = 5;
int reset = 7;
int pause;
int Distance1;
int period = 20000;
int state = 0;
int initial = 1400;
int standard = 1450;
int first = 1400;


void setup() {
  Serial.begin(9600);
  pinMode(vert, OUTPUT); //setting pin mode of 
  pinMode(hori, OUTPUT);
  pinMode(reset, INPUT);
  digitalWrite(hori, HIGH);
  delayMicroseconds(initial);
  digitalWrite(hori, LOW);
  delayMicroseconds(period - initial);
  digitalWrite(vert, HIGH);
  delayMicroseconds(standard);
  digitalWrite(vert, LOW);
  delayMicroseconds(period - standard);
}

void loop() {
  pause = digitalRead(reset);
  if (state == 0) {
    if (Serial.available() > 0) {
      char command = Serial.read(); //used to read the command from the processing code 

      
      switch (command) {
        case 'R':  //right case
          if (initial > 900) { //sets limits to the angle of the servo
            initial = initial - 50;
          }
          digitalWrite(hori, HIGH);
          delayMicroseconds(initial);
          digitalWrite(hori, LOW);
          delayMicroseconds(period - initial);
          break;
        case 'L':  //left case
          if (initial < 1900) { ////sets limits to the angle of the servo
            initial = initial + 50;
          }
          digitalWrite(hori, HIGH);
          delayMicroseconds(initial);
          digitalWrite(hori, LOW);
          delayMicroseconds(period - initial);
          break;
        case 'H':  // tilt up case
          if (standard > 1450) { ////sets limits to the angle of the servo
            standard = standard - 25;
          }
          digitalWrite(vert, HIGH);
          delayMicroseconds(standard);
          digitalWrite(vert, LOW);
          delayMicroseconds(period - standard);
          break;

        case 'W':  // Tilt down case
          if (standard < 2000) { //sets limits to the angle of the servo
            standard = standard + 25;
          }
          digitalWrite(vert, HIGH);
          delayMicroseconds(standard);
          digitalWrite(vert, LOW);
          delayMicroseconds(period - standard);
          break;
      }
    }

    if (pause==1) { // checking if pause button is pushed  
      Serial.println("Pausing");
      state = 1;
      delay(1000);
    }
  } else if (state == 1) {
    char command = Serial.read();
    if (pause==1) {
      state = 0;
    }
    delay(100);
  }
}
