PImage createFamilyCar() 
{
  PGraphics pg = createGraphics(40, 50);
  pg.beginDraw();
  
  // --- Wheels ---
  pg.fill(0);
  pg.noStroke();
  pg.rect(2, 7, 6, 8);   // Top Left
  pg.rect(32, 7, 6, 8);  // Top Right
  pg.rect(2, 35, 6, 8);  // Bottom Left
  pg.rect(32, 35, 6, 8); // Bottom Right
  
  // --- Body --- 
  pg.fill(255);
  pg.rect(8, 2, 24, 46, 3); 
  
  // --- Windows ---
  pg.fill(0);
  
  // --- Windshield ---
  pg.beginShape();
  pg.vertex(11, 12);
  pg.vertex(29, 12);
  pg.vertex(27, 20);
  pg.vertex(13, 20);
  pg.endShape(CLOSE);
  
  // --- Rear Window ---
  pg.rect(11, 38, 18, 5); 
  
  // --- Side Windows ---
  pg.rect(9, 22, 2, 13);  // Left
  pg.rect(29, 22, 2, 13); // Right
  
  pg.endDraw();
  pg.save("data/car1.png"); 
  return pg.get(); 
}

PImage create4x4Car() 
{
  PGraphics pg = createGraphics(45, 55);
  pg.beginDraw();
  
  // --- Wheels ---
  pg.fill(0);
  pg.noStroke();
  pg.rect(0, 6, 8, 12);
  pg.rect(36, 6, 8, 12);
  pg.rect(0, 36, 8, 12);
  pg.rect(36, 36, 8, 12);
  
  // --- Body ---
  pg.fill(255);
  pg.rect(6, 2, 32, 50, 2);
  
  // --- Roof ---
  pg.fill(150); // gray
  pg.rect(10, 15, 24, 23);
  
  // --- Windows ---
  pg.fill(0);
  pg.rect(10, 12, 24, 5);  // Front
  pg.rect(10, 36, 24, 4);  // Rear
  pg.rect(8, 19, 2, 15);   // Left side
  pg.rect(34, 19, 2, 15);  // Right side
  
  // Bumpers
  pg.fill(0); // darkgray
  pg.rect(12, 0, 20, 4);   // Front bumper
  
  pg.endDraw();
  pg.save("data/car2.png");
  return pg.get();
}

PImage createSpaceCar() 
{
  PGraphics pg = createGraphics(40, 60);
  pg.beginDraw();
  
  // --- Wheels ---
  pg.fill(0);
  pg.rect(5, 10, 6, 10);
  pg.rect(30, 10, 6, 10);
  pg.rect(2, 40, 10, 12);
  pg.rect(30, 40, 10, 12);
  
  // --- Body ---
  pg.fill(255);
  pg.stroke(120);
  pg.beginShape();
  pg.vertex(20, 0);
  pg.vertex(28, 10);
  pg.vertex(30, 30);
  pg.vertex(38, 55);
  pg.vertex(32, 58);
  pg.vertex(28, 50);
  pg.vertex(20, 53);
  pg.vertex(12, 50);
  pg.vertex(8, 58);
  pg.vertex(2, 55);
  pg.vertex(10, 30);
  pg.vertex(12, 10);
  pg.endShape(CLOSE);
  
  // --- Cockpit ---
  pg.fill(0);
  pg.noStroke();
  pg.beginShape();
  pg.vertex(20, 15);
  pg.vertex(25, 25);
  pg.vertex(25, 35);
  pg.vertex(20, 38);
  pg.vertex(15, 35);
  pg.vertex(15, 25);
  pg.endShape(CLOSE);
  
  // --- Jet ---
  pg.fill(0); 
  pg.ellipse(20, 55, 8, 9);
  
  pg.endDraw();
  pg.save("data/car3.png");
  return pg.get();
}

PImage createF1Car() 
{
  PGraphics pg = createGraphics(40, 60);
  pg.beginDraw();
  
  // --- Wheels ---
  pg.fill(0);
  pg.rect(0, 8, 10, 12);
  pg.rect(30, 8, 10, 12);
  pg.rect(0, 42, 10, 12);
  pg.rect(30, 42, 10, 12);
  
  // --- Front wheel bone ---
  pg.strokeWeight(2); 
  pg.line(10, 14, 30, 14);
  pg.noStroke();
  
  // --- Front Wing ---
  pg.fill(0); 
  pg.rect(6, 2, 28, 6);
  
  // --- Body ---
  pg.fill(255);
  pg.stroke(120);
  pg.beginShape();
  pg.vertex(18, 8);
  pg.vertex(22, 8);
  pg.vertex(24, 20);
  pg.vertex(28, 30);
  pg.vertex(28, 50);
  pg.vertex(12, 50);
  pg.vertex(12, 30);
  pg.vertex(16, 20);
  pg.endShape(CLOSE);
  
  // --- Cockpit ---
  pg.fill(0);
  pg.noStroke();
  pg.ellipse(20, 30, 8, 8);
  
  // --- Rear Wing ---
  pg.fill(0); 
  pg.rect(5, 52, 30, 6);
  
  pg.endDraw();
  pg.save("data/car4.png");
  return pg.get();
}
