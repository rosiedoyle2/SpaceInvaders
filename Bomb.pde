class Bomb{
  float x;
  float y;
  boolean onScreen = false;
  boolean bombHit = false;

 Bomb(int givenX, int givenY)
 {
   x = givenX;
   y = givenY;
 }
 
 void move()
 {
   if(mousePressed)
   {
     y = y + 5;
   }
   else
   {
     y = -300;
     x = mouseX;//random(BOMBRADIUS, SCREENY-BOMBRADIUS);
     onScreen = false;
   }
 }
 
 void draw()
 {
   fill(#FF7441);
   circle(x, y, BOMBRADIUS);
 }
 
 void offScreen()
 {
   if(y-BOMBRADIUS>=SCREENY)
   {
     onScreen = true;
   }
 }
 
 void collide(Shooter theShooter)
 {
   if (y+BOMBRADIUS>=theShooter.y() && x>=mouseX-SHOOTERWIDTH/2 && x<mouseX+SHOOTERWIDTH && !onScreen)
   {
     bombHit = true;
   }
 }
 
 boolean bombHit()
 {
   return bombHit;
 }
}
