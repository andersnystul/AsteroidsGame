ArrayList <Bullet> shots = new ArrayList <Bullet>();
class Bullet extends Floater 
{
  public Bullet (Spaceship bob) {
     myXspeed = bob.getXspeed();
     myYspeed = bob.getYspeed();
     myCenterX = bob.getCenterX();
     myCenterY = bob.getCenterY();
     myPointDirection = bob.getPointDirection();
     accelerate(6);
  }
  public void show () {
    fill(255,255,255);
    ellipse((float)myCenterX,(float)myCenterY,10,10);
  }
  public double getCenterX() {
   return myCenterX; 
  }
  public double getCenterY() {
   return myCenterY; 
  }
  public void move() {
    myCenterX += myXspeed;    
    myCenterY += myYspeed; 
  }
}
