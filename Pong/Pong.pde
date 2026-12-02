float posX;
float posY;
float velX;
float velY;

float ballRadius = 25;

float player1Y;
float player1X;

float playerW = 20;
float playerH = 100;

float player2X;
float player2Y;

int score1, score2;
int maxScore = 5;
int winner = 0;

boolean inPausa = false;
boolean wPremuto = false;
boolean sPremuto = false;
boolean iPremuto = false;
boolean kPremuto = false;

void setup() {
  size(800, 600);
  frameRate(60);
  resetBall();
  velX = 3;
  velY = 4;

  player1X = 50;
  player1Y = 50;
  player2X = width - 50;
  player2Y = 50;

  score1 = 0;
  score2 = 0;

  noStroke();
}

void draw() {
  background(0);

  if ( !inPausa && winner == 0 ) {
    moveBall();
    moveRacket();

    checkGoal();
    checkBorder();
    checkRacket();
  }

  drawBall();
  drawRacket();
  drawScore();
  drawPause();
  if ( winner != 0 ){
    drawWinner(winner);
  }
}

void keyPressed() {
  if ( key == 'p') inPausa = !inPausa;
  else if ( key == ' ') {
    winner = 0;
    score1 = 0;
    score2 = 0;
  }
  else if ( key == 's') sPremuto = true;
  else if ( key == 'w') wPremuto = true;
  else if ( key == 'i') iPremuto = true;
  else if ( key == 'k') kPremuto = true;
}

void keyReleased() {
  if ( key == 's') sPremuto = false;
  else if ( key == 'w') wPremuto = false;
  else if ( key == 'i') iPremuto = false;
  else if ( key == 'k') kPremuto = false;
}

void moveBall() {
  posX = posX + velX;
  posY = posY + velY;
}

void moveRacket() {
  if ( wPremuto )
    player1Y = player1Y-6;
  if ( sPremuto )
    player1Y = player1Y+6;

  if ( iPremuto )
    player2Y = player2Y-6;
  if ( kPremuto )
    player2Y = player2Y+6;
}

void checkGoal() {
  if ( posX > width + ballRadius  ) {
    setGoal(1);
  } else if ( posX < - ballRadius ) {
    setGoal(2);
  }
}


void setGoal(int player) {
  println("ha fatto gol player " + player);
  if ( player == 1 )
    score1++;
  else if ( player == 2 )
    score2++;
  else {
    println("c'è un errore controlla perché mi hai passato un player inesistente " + player );
    return;
  }
  println("score1 " + score1 + " score2 " + score2);
  if ( score1 >= maxScore || score2 >= maxScore ) {
    winner = player;
    if ( player == 1 ) println("ha vinto player1");
    else if ( player == 2 ) println("ha vinto player2");
  }
  resetBall();
}

void checkBorder() {
  if ( posY > height - ballRadius || posY < ballRadius ) {
    velY = -velY;
  }
}

boolean isCollidingWithRacket(float rx, float ry) {

  boolean isColliding = posX > rx - ballRadius && posX < rx + playerW + ballRadius &&
    posY > ry - ballRadius && posY < ry + playerH + ballRadius ;

  return isColliding;
}

void checkRacket() {
  if ( isCollidingWithRacket(player1X, player1Y) ) {
    velX = abs(velX);
  } else if ( isCollidingWithRacket(player2X, player2Y ) ) {
    velX = -abs(velX);
  }
}

void drawBall() {
  fill(255, 255, 255);
  ellipse(posX, posY, ballRadius*2, ballRadius*2);
}

void drawRacket() {

  fill(255, 255, 255);
  rect(player1X, player1Y, playerW, playerH);
  rect(player2X, player2Y, playerW, playerH);
}

void resetBall() {
  posX = width/2;
  posY = height/2;
}

void drawScore() {
  textSize(48);
  textAlign(CENTER, TOP);
  fill(255);
  text(score1, width/2 - 80, 20);
  text(score2, width/2 + 80, 20);
}

void drawPause() {
  if ( inPausa ) {
    textSize(64);
    textAlign(CENTER, CENTER);
    text("PAUSE", width/2, height/2);
  }
}

void drawWinner(int player){
  fill(0,180);
  rect(0,0,width,height);
  fill(255);
  textAlign(CENTER,CENTER);
  textSize(72);
  text("PLAYER " + player + " WIN", width/2,height/2 - 40);
  textSize(32);
  text("press SPACE to play again", width/2, height/2 + 40 );

}
