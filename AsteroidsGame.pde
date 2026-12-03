Spaceship bob = new Spaceship();
public void setup() 
{
  size(400,400);
  background(0);
  for (int i = 0; i < nightSky.length; i++) {
    nightSky[i] = new Star(); 
}
  for (int i = 0; i < 6; i++) {
    rocks.add(new Asteroid());
}}
public void draw() 
{
  background(0);
  bob.move();
  bob.show();
  for (int i = 0; i < shots.size(); i++) {
    shots.get(i).move();
    shots.get(i).show();
    if (shots.get(i).getCenterX() > width) {
      shots.remove(i);
      i--;
      break;}
    if (shots.get(i).getCenterY() > height) {
      shots.remove(i);
      i--;
      break; }
     for (int j = 0; j < rocks.size(); j++) {
       float d = dist((float)shots.get(i).getCenterX(),(float)shots.get(i).getCenterY(),(float)rocks.get(j).getCenterX(),(float)rocks.get(j).getCenterY());
         if (d < 10) {
           rocks.remove(j);
           rocks.add(new Asteroid());
           j--;
           shots.remove(i);
           i--;
           break;} }
    }
  for (int i = 0; i < nightSky.length; i++) {
   nightSky[i].show();
}
for (int i = 0; i < rocks.size(); i++) {
   rocks.get(i).move();
   rocks.get(i).show();
   float d = dist((float)bob.getCenterX(),(float)bob.getCenterY(),(float)rocks.get(i).getCenterX(),(float)rocks.get(i).getCenterY());
   if (d < 10) {
     rocks.remove(i);
     rocks.add(new Asteroid());
     i--;}
}
}

public void keyPressed(){
 if (key == 'h' || key =='H') {
  bob.setXspeed(0);
  bob.setYspeed(0);
  bob.getXspeed();
  bob.getYspeed();
  bob.setCenterX((int)(Math.random()*400));
  bob.setCenterY((int)(Math.random()*400));
  bob.getCenterX();
  bob.getCenterY();
  bob.setPointDirection(Math.random()*400);
  bob.getPointDirection();}
 if (key == 'w' || key =='W') {
  bob.accelerate(1); }
 if (key == 'a' || key =='A') {
  bob.turn(10);
 }
 if (key == 'd' || key =='D') {
  bob.turn(-10); }
 if (key == ' ') {
  shots.add(new Bullet(bob)); } 
 }
