import gab.opencv.*; // Mrmemmo
import processing.video.*; // Mrmemmo
import java.awt.*; // Mrmemmo
import processing.serial.*;

Serial myPort;
Capture video; // Mrmemmo
OpenCV opencv;// Mrmemmo

void setup() {
  size(640, 480);// Mrmemmo
  video = new Capture(this, 640, 480,60); // Mrmemmo
  opencv = new OpenCV(this, 640, 480); // Mrmemmo
  opencv.loadCascade(OpenCV.CASCADE_FRONTALFACE); //Mrmemmo
  myPort = new Serial(this, "COM4", 9600);
  myPort.clear();
  video.start(); //Mrmemmo
}

void draw() { //mrmemmo
  opencv.loadImage(video); //mrmemmo

  image(video, 0, 0 ); //Mrmemmo

  noFill(); //Mrmemmo
  stroke(0, 255, 0); //mrmemmo
  strokeWeight(3); //mrmemmo
  Rectangle[] faces = opencv.detect();//Mrmemmo

  if (faces.length > 0) {
    int largestFaceTemp = findLargestFaceTemp(faces);
    Rectangle largestFace = faces[largestFaceTemp];
    
    rect(largestFace.x, largestFace.y, largestFace.width, largestFace.height); //mrmemmo
    
    // Calculate the position of the largest face relative to the screen center
    int centerX = width / 2;
    int centerY = height / 2;
    
    int faceX = largestFace.x + largestFace.width / 2;
    int faceY = largestFace.y + largestFace.height / 2;
    
    int horizontalDistance = faceX - centerX;
    int verticalDistance = faceY - centerY;
    
    // Define thresholds for position detection
    int threshold = 100; // Adjust as needed
    int vertthreshold=100;
    
    // Send signals based on face position
    if (horizontalDistance < -threshold) {
      myPort.write('L'); // Signal for face on the left
      print("L");
      delay(100);
    } else if (horizontalDistance > threshold) {
      myPort.write('R'); // Signal for face on the right
      print("R");
      delay(100);
    }
    else{
    }
    
    if (verticalDistance < -vertthreshold) {
      myPort.write('H'); // Signal for face high
      println("H");
      delay(100);
    } else if (verticalDistance > vertthreshold) {
      myPort.write('W'); // Signal for face low
      println("W");
      delay(100);
    }else{
    }
  }
}

int findLargestFaceTemp(Rectangle[] faces) {
  int largestFaceTemp = 0;
  float largestArea = 0;
  
  for (int i = 0; i < faces.length; i++) {
    float currentArea = faces[i].width * faces[i].height;
    if (currentArea > largestArea) {
      largestArea = currentArea;
      largestFaceTemp = i;
    }
  }
  
  return largestFaceTemp;
}

void captureEvent(Capture c) {
  c.read();
}
// All code marked with mrmemmo comes from
//mrmemmo(05/10/2021)<OpenCVProcessing.pde>[Processing]https://gist.github.com/mrmemmo/ 
