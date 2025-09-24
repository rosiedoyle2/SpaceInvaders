class Alien
{
  int x;
  int y;
  boolean moveRight = true;
  boolean moveLeft = false;
  int leftCounter = 0;
  int rightCounter = 0;
  int status;
  int direction;
  PImage normalImg;
  PImage explodeImg;
  
  Alien(int xpos, int ypos, PImage okImg, PImage exImg)
  {
    x = xpos;
    y = ypos;
    status = ALIEN_ALIVE;
    normalImg=okImg;
    explodeImg=exImg;
    direction=FORWARD;
  }
  
  int x()
  {
   return x; 
  }
  int y()
  {
    return y;
  }
  int width()
  {
    return invader.width;
  }
  int height()
  {
    return invader.height;
  }
  
  void move()
  {
    if (moveRight)
    {
      x++;
      if (x>=SCREENX-invader.width)
      {
        moveRight = false;
      }
    } else
    {
      if (leftCounter<=invader.height)
      {
        y++;
        leftCounter++;
      }

      if (leftCounter>=invader.height)
      {
        if (x>=0)
        {
          x--;
        }
        if (x<=0 && rightCounter<=invader.height)
        {
          y++;
          rightCounter++;
        }
        if (x<=0 && rightCounter>=invader.height)
        {
          moveRight = true;
          rightCounter = 0;
          leftCounter = 0;
        }
      }
    }
  }

  void draw()
  {
    if (status==ALIEN_ALIVE)
    {
      image(normalImg, x, y);
    } else if (status!=ALIEN_DEAD)
    {
      image(explodeImg, x, y);
      status++;
    }
    /* Draw the alien using the image() method demonstrated in class */
  }

  void die()
  {
    if (status==ALIEN_ALIVE)
    {
      status++;
    }
  }
  
  int status()
  {
    return status;
  }
}
