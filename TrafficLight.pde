class TrafficLight
{
  int x, y;           // position of the traffic light
  boolean isHorizontal; 
  int rtPos;          // 0=Right, 1=Left, 2=Top, 3=Bottom

  TrafficLight(int x, int y, boolean isHorizontal, int rtPos)
  {
    this.x = x;
    this.y = y;
    this.isHorizontal = isHorizontal;
    this.rtPos = rtPos;
  }

  // Draw the main traffic light (R/Y/G) + small right-turn sub-light (1 green circle)
  // mainLight: 0=red, 1=yellow, 2=green (for straight and turn left)
  // rtLight: 0=off, 2=green (for right-turn)
  void display(int mainLight, int rtLight)
  {
    // --- Main traffic light box ---
    fill(0);
    if (!isHorizontal)
    {
      rect(x, y, 40, 110, 5); // vertical box
    }
    else
    {
      rect(x, y, 110, 40, 5); // horizontal box
    }

    // Positions for R, Y, G circles
    float rX = x + 20;
    float rY = y + 20;
    float yX, yY, gX, gY;

    if (isHorizontal)
    {
      // Horizontal 
      yX = x + 55; 
      yY = y + 20;
      gX = x + 90; 
      gY = y + 20;
    }
    else
    {
      // Vertical 
      yX = x + 20; 
      yY = y + 55;
      gX = x + 20; 
      gY = y + 90;
    }

    // Red circl
    if ( mainLight == 0)
    {
      fill(255,0,0);
    }
    else
    {
      fill(80,0,0);
      
    }
    ellipse(rX, rY, 25, 25);

    // Yellow circle
    if(mainLight == 1)
    {
      fill(255,255,0);
    }
    else
    {
      fill(80,80);
    }
    ellipse(yX, yY, 25, 25);

    // Green circle
    if(mainLight == 2)
    {
      fill(0,255,0);
    }
    else
    {
      fill(0,80,0);
    }
    ellipse(gX, gY, 25, 25);

    // --- Right turn light, 1 green circle ---
    float rtBoxX, rtBoxY, rtCircleX, rtCircleY;
    
    if (rtPos == 0) // Right of vertical 
    {
       rtBoxX = x + 44; 
       rtBoxY = y + 75;
       rtCircleX = x + 59; 
       rtCircleY = y + 90;
    }
    else if (rtPos == 1) // Left of vertical 
    {
       rtBoxX = x - 34; 
       rtBoxY = y + 75;
       rtCircleX = x - 19; 
       rtCircleY = y + 90;
    }
    else if (rtPos == 2) // Top of horizontal 
    {
       rtBoxX = x + 75;
       rtBoxY = y - 34;
       rtCircleX = x + 90; 
       rtCircleY = y - 19;
    }
    else // rtPos == 3, Bottom of horizontal 
    {
       rtBoxX = x + 75; 
       rtBoxY = y + 44;
       rtCircleX = x + 90; 
       rtCircleY = y + 59;
    }

    fill(0);
    rect(rtBoxX, rtBoxY, 30, 30, 4);

    if (rtLight == 2) 
    {
      fill(0, 255, 0);
    }
    else 
    {
      fill(0, 50, 0);
    }
    ellipse(rtCircleX, rtCircleY, 20, 20);

    // Small symbol
    fill(0);
    textSize(9);
    textAlign(CENTER, CENTER);
    text("R", rtCircleX, rtCircleY - 1);

  }
}

// ---TRAFFIC LIGHTS ---
void updateTrafficLights() 
{
  phaseTimer++;
  if (phaseTimer > phaseDuration[lightPhase])
  {
    lightPhase = (lightPhase + 1) % 4; // 0 -> 1 -> 2 -> 3 -> 0 -> 1....
    phaseTimer = 0;
  }
  if (lightPhase == 0)  //If Vertical = Green, then Horizontal = Red
  { 
    verticalLight = 2; 
    horizontalLight = 0; 
    // Right-turn: H cars can turn right safely (merge into V traffic flow)
    verticalRightLight = 0;
    horizontalRightLight = 2;
  }
  if (lightPhase == 1) //If Vertical = Yellow, then Horizontal = Red
  { 
    verticalLight = 1; 
    horizontalLight = 0; 
    verticalRightLight = 0;
    horizontalRightLight = 0;
  }
  if (lightPhase == 2)  //If Vertical = Red, Then Horizontal = Green
  { 
    verticalLight = 0;
    horizontalLight = 2; 
    // Right-turn: V cars can turn right safely (merge into H traffic flow)
    verticalRightLight = 2;
    horizontalRightLight = 0;
  }
  if (lightPhase == 3)  //If Horizontal = Yellow, then Vertical = Red
  { 
    verticalLight = 0; 
    horizontalLight = 1; 
    verticalRightLight = 0;
    horizontalRightLight = 0;
  }
}
