/* Declare an Alien */
PImage invader;
PImage exploding;
Shooter theShooter;
Alien[] aliens = new Alien [15];
Bomb theBomb;
alienBomb theAlienBomb;
int x = 20;
int y = 0;
Bullet theBullet;

void settings()
{
  size(SCREENX, SCREENY);
}
void setup() {
  background(0);
  invader = loadImage("invader.GIF");
  exploding = loadImage("exploding.GIF");
  theShooter = new Shooter(SCREENY-MARGIN-SHOOTERHEIGHT);
  theBomb = new Bomb (SCREENX/2, BOMBRADIUS);
  for (int i=0; i<aliens.length; i++)
  {
    aliens[i] = new Alien ((i*invader.width), 20, invader, exploding);
  }
  /* create a new alien object */
}

void draw()
{
  background(0);
  theShooter.draw();
  for (int i=0; i<aliens.length; i++)
  {
    aliens[i].move();
    aliens[i].draw();
  }
  if (theBullet!=null)
  {
    theBullet.draw();
    theBullet.move();
    theBullet.collide(aliens);
  }
  theBomb.move();
  theBomb.draw();
  theBomb.offScreen();
  theBomb.collide(theShooter);
  if (theBomb.bombHit())
  {
    PFont restartFont = loadFont("Bauhaus93-48.vlw");
    textFont(restartFont);
    text("GAME OVER!", 70, 190);
    noLoop();
  }
}

void mousePressed()
{
  theBullet = new Bullet(mouseX-BULLETSIZE/2, SCREENY-SHOOTERHEIGHT-MARGIN-POINTERHEIGHT);
}

