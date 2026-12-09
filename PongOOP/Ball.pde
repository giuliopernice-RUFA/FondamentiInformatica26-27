class Ball{

    float posX;
    float posY;
    float velX;
    float velY;
    
    float radius;
    float diameter;
    
    color c;
    
    Ball(color _c, float _velX, float _velY){
    
      posX = width/2;
      posY = height/2;
      velX = _velX;
      velY = _velY;
      radius = 25;
      diameter = radius*2;
      c = _c;
    
    }
    
    void move(){
      posX += velX;
      posY += velY;
    }
    
    void display(){
      fill(c);
      ellipse(posX,posY,diameter,diameter);
    }
    
    void checkBorder(){
      if ( posY > height - radius || posY < radius ){
        velY = -velY;
      }
    }
    
    void checkGoal(){
      if ( posX > width + radius ){
          reset();
      }
      else if ( posX < -radius ){
        reset();
      }
    }
    
    boolean isCollidingWithPlayer(Player p){
        boolean isColliding = /* da modificare */ true;
        return  isColliding;
    }
    
    void reset(){
      posX = width/2;
      posY = height/2;
    }
}
