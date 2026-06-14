class Car 
{
  float x, y, speed, scale, currentSpeed;
  int imageType;
  color carColor;
  boolean selected = false;

  int moveDir; // heading: 0=down, 1=right, 2=up, 3=left
  int direction; //spawn side: 0=top, 1=left, 2=bottom, 3=right
  
  int turnDecision; // 0=straight, 1=turnLeft, 2=turnRight
  boolean turned = false; 
  float manualSpeed = 0;
  float targetManualSpeed = 0;
  int manualState = 0; // 0=auto, 1=drive, 2=reverse
  boolean isInAccident = false;

  Car(float startSpeed, float s, color c, int img) 
  {
    speed = startSpeed; 
    currentSpeed = startSpeed; 
    scale = s; 
    carColor = c; 
    imageType = img;
    direction = (int)random(4); // 0=top, 1=left, 2=bottom, 3=right
    turnDecision = (int)random(3); // 0=straight, 1=turnLeft, 2=turnRight

    // ---- Spawn position based on direction and road ----

    if (direction == 0) // Spawn at top, going down
    {
      moveDir = 0;
      
      y = offsetY - 40;
      if (turnDecision == 2) // right turn 
      {
        x = verticalRoadX + 22.5; // make the car to the road center
      }
      else // straight or left turn 
      {
        x = verticalRoadX + 67.5; // make the car to the road center
      }
    }
    else if (direction == 1) // Spawn at left, going right
    {
      moveDir = 1;
      
      x = -40;
      if (turnDecision == 2) // right turn 
      {
        y = horizontalRoadY + 157.5; // make the car to the road center
      }
      else // straight or left turn 
      {
        y = horizontalRoadY + 112.5; // make the car to the road center
      }
    }
    else if (direction == 2) // Spawn at bottom, going up
    {
      moveDir = 2;
      
      y = height + 40 ; // below screen 
      if (turnDecision == 2) // right turn 
      {
        x = verticalRoadX + 157.5; // make the car to the road center
      }
      else // straight or left turn 
      {
        x = verticalRoadX + 112.5; // make the car to the road center
      }
    }
    else // direction == 3, Spawn at right, going left
    {
      moveDir = 3;
      
      x = width + 40 ; // right of screen 
      if (turnDecision == 2) // right turn 
      {
        y = horizontalRoadY + 22.5; // make the car to the road center
      }
      else // straight or left turn
      {
        y = horizontalRoadY + 67.5; // make the car to the road center
      }
    }
  }

  void moveCar(int vLight, int hLight, int vRightLight, int hRightLight, ArrayList<Car> allCars, boolean collisionPrevention, boolean playMode) 
  {
    if (isInAccident) 
    {
      return;
    }

    if (playMode && selected)
    {
      // Lerp manual speed towards current target (0 if keys released)
      manualSpeed = lerp(manualSpeed, targetManualSpeed, 0.1);

      if (abs(manualSpeed) > 0.01) 
      {
        float speedBoost;
        if(shiftPressed == true)
        {
          speedBoost = 2.5; // Boost the car speed
        }
        else
        {
          speedBoost = 1; // normal speed
        }
        
        if (moveDir == 0)  // Move Down
        {
          y += manualSpeed * speedBoost;
        }
        else if (moveDir == 1) //Move Right
        {
          x += manualSpeed * speedBoost;
        }
        else if (moveDir == 2) //Move Up
        {
          y -= manualSpeed * speedBoost;
        }
        else if (moveDir == 3) //Move Left
        {
          x -= manualSpeed * speedBoost; 
        }
      }
      return; 
    }
    
    // --- CollisionPrevention and Play mode ---
    boolean CP = collisionPrevention || playMode;

    float stopDist = 100; // distance from traffic light to start stopping
    float safeGapNormal = 60; // distance between car for normal mode
    float safeGapCP = 140;    // distance between car for CP and play mode
    boolean shouldStop = false;

    // --- Intersection center ---
    float intersectX = verticalRoadX + verticalRoadW / 2.0;
    float intersectY = horizontalRoadY + horizontalRoadH / 2.0;

    // ---  Car turning logic ---
    if (!turned) //If not turned yet is true
    {
      if (moveDir == 0 && y >= intersectY) // going down , reached intersection
      {
        turned = true;
        if (turnDecision == 1) // turn left -> go right 
        {
          moveDir = 1;
          y = horizontalRoadY + 112.5; // change it from the vertical Y to Horizontal Y
        }
        else if (turnDecision == 2) // turn right -> go left 
        {
          moveDir = 3;
          y = horizontalRoadY + 67.5; //change it from the vertical Y to Horizontal Y
        }
        // turnDecision == 0: straight, moveDir stays 0
      }
      
      else if (moveDir == 1 && x >= intersectX) // going right, reached intersection
      {
        turned = true;
        if (turnDecision == 1) // turn left -> go up
        {
          moveDir = 2;
          x = verticalRoadX + 112.5; // change it from the Horizontal X to vertical X 
        }
        else if (turnDecision == 2) // turn right -> go down
        {
          moveDir = 0;
          x = verticalRoadX + 67.5; // change it from the Horizontal X to vertical X 
        }
        // turnDecision == 0: straight, moveDir stays 1
      }

      else if (moveDir == 2 && y <= intersectY) // going up, reached intersection
      {
        turned = true;
        if (turnDecision == 1) // turn left -> go left on screen
        {
          moveDir = 3;
          y = horizontalRoadY + 67.5; // change it from the vertical Y to Horizontal Y 
        }
        else if (turnDecision == 2) // turn right -> go right 
        {
          moveDir = 1;
          y = horizontalRoadY + 112.5; // change it from the vertical Y to Horizontal Y
        }
        // turnDecision == 0: straight, moveDir stays 2
      }

      else if (moveDir == 3 && x <= intersectX) // going left, reached intersection
      {
        turned = true;
        if (turnDecision == 1) // turn left -> go down
        {
          moveDir = 0;
          x = verticalRoadX + 67.5; // change it from the Horizontal X  to vertical X 
        }
        else if (turnDecision == 2) // turn right -> go up
        {
          moveDir = 2;
          x = verticalRoadX + 112.5; // change it from the Horizontal X  to vertical X 
        }
      }
    }

    // --- Traffic light stopping logic ---
    if (!turned)
    {
      if (direction == 0) // from top, going south
      {
        float distanceToStop = (horizontalRoadY - 40) - y;
        if (distanceToStop <= stopDist && distanceToStop > 0) 
        {
          if (turnDecision == 2) // right turn checks right-turn light
          {
            if (vRightLight != 2) 
            {
              shouldStop = true;
            }
          }
          else // straight or left checks straight light
          {
            if (vLight != 2) 
            {
              shouldStop = true;
            }
          }
        }
      }
      else if (direction == 1) // from left, going east
      {
        float distanceToStop = (verticalRoadX - 40) - x;
        if (distanceToStop <= stopDist && distanceToStop > 0) 
        {
          if (turnDecision == 2) // right turn checks right-turn light
          {
            if (hRightLight != 2) 
            {
              shouldStop = true;
            }
          }
          else
          {
            if (hLight != 2) 
            {
              shouldStop = true;
            }
          }
        }
      }
      else if (direction == 2) // from bottom, going north
      {
        float distanceToStop = y - (horizontalRoadY + horizontalRoadH + 40);
        if (distanceToStop <= stopDist && distanceToStop > 0) 
        {
          if (turnDecision == 2) // right turn checks right-turn light
          {
            if (vRightLight != 2) 
            {
              shouldStop = true;
            }
          }
          else
          {
            if (vLight != 2) 
            {
              shouldStop = true;
            }
          }
        }
      }
      else if (direction == 3) // from right, going west
      {
        float distanceToStop = x - (verticalRoadX + verticalRoadW + 40);
        if (distanceToStop <= stopDist && distanceToStop > 0) 
        {
          if (turnDecision == 2) // right turn checks right-turn light
          {
            if (hRightLight != 2) 
            {
              shouldStop = true;
            }
          }
          else
          {
            if (hLight != 2) 
            {
              shouldStop = true;
            }
          }
        }
      }
    }
    // --- Check if have accidents in intersection before entering ---
    if (!turned)
    {
      float distanceToStop = 0;
      if (direction == 0) 
      {
        distanceToStop = (horizontalRoadY - 40) - y;
      }
      else if (direction == 1) 
      {
        distanceToStop = (verticalRoadX - 40) - x;
      }
      else if (direction == 2) 
      {
        distanceToStop = y - (horizontalRoadY + horizontalRoadH + 40);
      }
      else if (direction == 3) 
      {
        distanceToStop = x - (verticalRoadX + verticalRoadW + 40);
      }
      
      if (distanceToStop <= stopDist && distanceToStop > -30) // Near or just entered intersection stop line
      {
        for (Car other : allCars)
        {
          if (other != this)
          {    
            boolean blocking = false;
            float pathWidth = 40; 
            
            // 1. Stop if our path way is blocked by an accident
            if (other.isInAccident) 
            {
              if (moveDir == 0 || moveDir == 2) 
              {
                 if (abs(other.x - x) < pathWidth && abs(other.y - intersectY) < 100)
                 {
                   blocking = true;
                 }
              } 
              else if (moveDir == 1 || moveDir == 3)
              {
                 if (abs(other.y - y) < pathWidth && abs(other.x - intersectX) < 100) 
                 {
                   blocking = true;
                 }
              }
            }
            
            // 2. In CP mode, wait until the intersection is clear or at least not blocked
            if (!blocking && CP && !other.isInAccident)
            {
              float ixMin = verticalRoadX - 10;
              float ixMax = verticalRoadX + verticalRoadW + 10;
              float iyMin = horizontalRoadY - 10;
              float iyMax = horizontalRoadY + horizontalRoadH + 10;
              
              // If ANY car is in the intersection, we wait
              if (other.x > ixMin && other.x < ixMax && other.y > iyMin && other.y < iyMax) 
              {
                 blocking = true;
              }
            }

            if (blocking) 
            {
               shouldStop = true;
               break;
            }
          }
        }
      }
    }
    
    // --- Collision Prevention mode ---
    if (CP) 
    {
      float cpGap = safeGapCP;

      for (Car other : allCars)
      {
        if (other == this)
        {
          continue;
        }
        
        // Stop if accidents ahead even 
        boolean isAccidentAhead = false;
        if (other.isInAccident) 
        {
            
            if (moveDir == 0 && other.y > y && other.y - y < cpGap * 1.5 && abs(other.x - x) < 40) 
            {
              isAccidentAhead = true;
            }
            if (moveDir == 1 && other.x > x && other.x - x < cpGap * 1.5 && abs(other.y - y) < 40) 
            {
              isAccidentAhead = true;
            }
            if (moveDir == 2 && other.y < y && y - other.y < cpGap * 1.5 && abs(other.x - x) < 40) 
            {
              isAccidentAhead = true;
            }
            if (moveDir == 3 && other.x < x && x - other.x < cpGap * 1.5 && abs(other.y - y) < 40) 
            {
              isAccidentAhead = true;
            }
        }
        if (isAccidentAhead) 
        {
            shouldStop = true;
            break;
        }

        // --- Emergency Radius Check ---
        // if any car is within 70 pixels and we are overlapping in width, stop immediately
        if (abs(other.x - x) < 45 && abs(other.y - y) < 45) 
        {
          shouldStop = true;
          break;
        }

        if (moveDir == 0) // going down: look for cars below in the same lane
        {
          if (other.y > y && other.y - y < cpGap && abs(other.x - x) < 40)
          {
            shouldStop = true;
            break;
          }
        }
        else if (moveDir == 1) // going right: look for cars at right in the same lane
        {
          if (other.x > x && other.x - x < cpGap && abs(other.y - y) < 40)
          {
            shouldStop = true; 
            break;
          }
        }
        else if (moveDir == 2) // going up: look for cars above in the same lane
        {
          if (other.y < y && y - other.y < cpGap && abs(other.x - x) < 40)
          {
            shouldStop = true; 
            break;
          }
        }
        else if (moveDir == 3) // going left: look for cars at left in the same lane
        {
          if (other.x < x && x - other.x < cpGap && abs(other.y - y) < 40)
          {
            shouldStop = true; 
            break;
          }
        }
      }
    }
    else
    {
      // --- Normal mode same direction only ---
      if (!turned)
      {
        if (direction == 0) // top to bottom
        {
          for (Car other : allCars) 
          {
            if (other != this && other.direction == 0 && other.y > y && other.y - y < safeGapNormal) 
            {
              shouldStop = true;
              break; 
            }
          }
        }
        else if (direction == 1) // left to right
        {
          for (Car other : allCars)
          {
            if (other != this && other.direction == 1 && other.x > x && other.x - x < safeGapNormal) 
            { 
              shouldStop = true;
              break; 
            }
          }
        }
        else if (direction == 2) // bottom to top
        {
          for (Car other : allCars) 
          {
            if (other != this && other.direction == 2 && other.y < y && y - other.y < safeGapNormal) 
            {
              shouldStop = true; 
              break; 
            }
          }
        }
        else if (direction == 3) // right to left
        {
          for (Car other : allCars)
          {
            if (other != this && other.direction == 3 && other.x < x && x - other.x < safeGapNormal) 
            { 
              shouldStop = true; 
              break; 
            }
          }
        }
      }
    }
    
    if (shouldStop) 
    {
      currentSpeed = lerp(currentSpeed, 0, 0.4); // slow down faster
      if (currentSpeed < 0.05) 
      {
        currentSpeed = 0;
      }
    }
    else 
    {
      currentSpeed = lerp(currentSpeed, speed, 0.1); 
    }

    if (currentSpeed > 0) 
    {
      if (moveDir == 0) 
      {
        y += currentSpeed; 
      }
      else if (moveDir == 1)
      {
        x += currentSpeed;
      }
      else if (moveDir == 2)
      {
        y -= currentSpeed;
      }
      else if (moveDir == 3)
      {
        x -= currentSpeed;
      }
    }
  }

  void drawCar() 
  {
    pushMatrix(); //Grouping 
    translate(x,y); // move drawing to car position
    scale(scale);

    // --- Rotate based on moving direction, not spawn direction ---
    if (moveDir == 0) 
    {
      rotate(PI);  //facing down
    }
    else if (moveDir == 1)
    {
      rotate(HALF_PI); //facing right
    }
    else if (moveDir == 2)
    {
      rotate(0);  //facing up
    }
    else if (moveDir == 3)
    {
      rotate(-HALF_PI); //facing left
    }
    
    if (imageType == 1 && img1 != null) 
    { 
      tint(carColor); 
      imageMode(CENTER); 
      image(img1,0,0);     
    }
    else if (imageType == 2 && img2 != null) 
    { 
      tint(carColor); 
      imageMode(CENTER); 
      image(img2,0,0); 
    }
    else if (imageType == 3 && img3 != null) 
    { 
      tint(carColor); 
      imageMode(CENTER); 
      image(img3,0,0); 
    }
    else if (imageType == 4 && img4 != null) 
    { 
      tint(carColor); 
      imageMode(CENTER); 
      image(img4,0,0); 
    }
    else 
    {
      // --- if no image draw simple car ---
      fill(carColor); 
      rect(-20, -25, 40, 50); // main car body
      fill(0); 
      rect(-25, -20, 10, 12); // top-left wheel
      rect(15, -20, 10, 12);  // top-right wheel
      rect(-25, 12, 10, 12);  // bottom-left wheel
      rect(15, 12, 10, 12);   // bottom-right wheel
    }
    if (selected) 
    { 
      // --- Draw yellow border around car when selected ---
      stroke(255,255,0); 
      strokeWeight(4/scale); 
      noFill(); 
      rect(-27,-32,54,69);
      noStroke();
    }
    popMatrix(); //Reset drawing settings
  }

  boolean offScreen() 
  {
    // --- Checks if car left the screen ---
    if (moveDir == 0 && y > height) // going down
    {
      return true;
    }
    else if (moveDir == 1 && x > width) // going right
    {
      return true;
    }
    else if (moveDir == 2 && y < 0) // going up
    {
      return true;
    }
    else if (moveDir == 3 && x < 0) // going left
    {
      return true;
    }
    else
    {
      return false;
    }
  }

  boolean collidesWith(Car other) 
  {
    // --- Checks if two cars crash ---
    // --- hw = half width,  hh = half high ---
    
    float hw;
    float hh;
    if ( moveDir == 0 || moveDir == 2) // vertical move direction
    {
      hw = 20 * scale;
    }
    else //Horizontal move direction
    {
      hw = 25 * scale;
    }
    
    if (moveDir == 0 || moveDir == 2) 
    {
      hh = 25 * scale;
    }
    else
    {
      hh = 20 * scale;
    }
    
    // ---Other car size---
    float ohw;
    float ohh;
    
    if (other.moveDir == 0 || other.moveDir == 2)
    {
      ohw = 20 * other.scale;
    }
    else
    {
      ohw = 25 * other.scale;
    }
    
    if (other.moveDir == 0 || other.moveDir == 2)
    {
      ohh = 25 * other.scale;
    }
    else
    {
      ohh = 20 * other.scale;
    }
    
    // --- If distance between cars is smaller than combined size then it is collision ---
    if ( abs(x - other.x) < hw + ohw && abs(y - other.y) < hh + ohh)
    {
      return true;
    }
    else
    {
      return false;
    }
  }

  boolean isClicked(float mx, float my) 
  {
    float hw;
    float hh;
    if ( moveDir == 0 || moveDir == 2)
    {
      hw = 20 * scale;
    }
    else
    {
      hw = 25 * scale;
    }
    
    if (moveDir == 0 || moveDir == 2)
    {
      hh = 25 * scale;
    }
    else
    {
      hh = 20 * scale;
    }
    
    //Checks if mouse clicked the car
    if( abs(x - mx) < hw && abs(y - my) < hh)
    {
      return true;
    }
    else
    {
      return false;
    }
  }

  boolean collidesWithRoadside() 
  {
    float hw;
    if( moveDir % 2 == 0) 
    {
      hw = 20 * scale;
    }
    else
    {
      hw = 25 * scale;
    }
    
    float hh;
    if(moveDir % 2 == 0)
    {
      hh = 25 * scale;
    }
    else
    {
      hh = 20 * scale;
    }
    // Vertical road X within [400, 600], Y from offsetY to height
    boolean inVertical;
    if (x -hw >= verticalRoadX && x + hw <= verticalRoadX + verticalRoadW)
    {
      inVertical = true;
    }
    else
    {
      inVertical = false;
    }
    // Horizontal road Y within [500, 700], X from 0 to width
    boolean inHorizontal ;
    if (y -hh >= horizontalRoadY && y + hh <= horizontalRoadY + horizontalRoadH)
    {
      inHorizontal = true;
    }
    else
    {
      inHorizontal = false;
    }
    
    if (inVertical || inHorizontal)
    {
      return false; // if it on the road then collidesWithRoad is false
    }
    return true; // if it not then coolideWithRoad is true
  }
}
