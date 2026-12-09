void setup(){


  int myArea = getAreaRectangle(4,20);
  println(myArea);
  myArea++;
  println(myArea);
}


int getAreaRectangle( int w, int h){

  int area = w*h;
  return area;
}
