class Shooter {
  int xPosition; int yPosition;
  color paddleColour = (#FF0005);
  int pointerYPos = SCREENY-SHOOTERHEIGHT-MARGIN-POINTERHEIGHT;
  Shooter(int screen_y)
  {
  xPosition = SCREENX/2;
  yPosition = screen_y;
  }
  void move (int x)
  {
    if(x>SCREENX-SHOOTERWIDTH) xPosition = SCREENX-SHOOTERWIDTH;
    else xPosition=x;
  }
  void draw()
  {
    fill(paddleColour);
    noStroke();
    rect(mouseX-SHOOTERWIDTH/2, yPosition, SHOOTERWIDTH, SHOOTERHEIGHT);
    rect(mouseX-POINTERWIDTH/2, pointerYPos, POINTERWIDTH, POINTERHEIGHT);
  }
  
  int x()
  {
    return xPosition;
  }
  int y()
  {
    return yPosition;
  }
}
