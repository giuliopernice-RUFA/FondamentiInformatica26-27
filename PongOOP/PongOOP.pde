Ball myBall1;
Ball myBall2;
Ball myBall3;

void setup()
{
  size(800, 600);
  myBall1 = new Ball(color(#00FCE9), -3.1,4.0);
  myBall2 = new Ball(color(#FF0F68),5.0,-8.3);
  myBall3 = new Ball(color(#FFDD1A),3.2,7.1);
}

void draw() {
  background(0);
  myBall1.move();
  myBall1.checkBorder();
  myBall1.checkGoal();
  myBall1.display();
  
  myBall2.move();
  myBall2.checkBorder();
  myBall2.checkGoal();
  myBall2.display();
  
  myBall3.move();
  myBall3.checkBorder();
  myBall3.checkGoal();
  myBall3.display();
}
