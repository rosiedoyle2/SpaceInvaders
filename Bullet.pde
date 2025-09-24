class Bullet
{
  int x;
  int y;
  int deathCount = 0;

  Bullet(int x, int y)
  {
    this.x=x;
    this.y=y;
  }

  void move()
  {
    y = y-10;
  }

  void draw()
  {
    fill(#FF0005);
    rect (x, y, BULLETSIZE, BULLETSIZE);
  }

  void collide(Alien theAliens[])
  {
    for (int i=0; i<theAliens.length; i++)
    {
      if (x > theAliens[i].x()
        && x < theAliens[i].x()+theAliens[i].width()
        && y > theAliens[i].y()
        && y <theAliens[i].y()+theAliens[i].height()) {
        theAliens[i].die();
        return;
      }
    }
  }
  
}
