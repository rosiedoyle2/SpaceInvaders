class alienBomb 
{
  int x;
  int y;
  boolean bombHit = false;

  alienBomb(int xpos, int ypos)
  {
    x = xpos;
    y = ypos;
  }

  void move()
  {
      y = y-3;
  }

  void collide(Shooter theShooter)
  {
    if (y>=theShooter.y() && x>=theShooter.x() && x<=theShooter.x()+SHOOTERWIDTH)
    {
      bombHit = true;
    }
  }
  
  void draw()
  {
   fill(#FF7441);
   circle(x, y, ALIENBOMB);
  }
  
  boolean bombHit()
  {
    return bombHit;
  }

  int y()
  {
    return y;
  }
}
