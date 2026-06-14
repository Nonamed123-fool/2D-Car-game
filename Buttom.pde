class Button 
{
  float x, y, w, h; String label;
  Button(float xx, float yy, float ww, float hh, String l) 
  {
    x=xx; y=yy; w=ww; h=hh; label=l; 
  }
  
  void display() 
  {
    boolean isRollOver = (mouseX > x && mouseX < x+w && mouseY > y && mouseY < y+h);
    noStroke();

    // --- button colors ---
    if (label == "Save" || label == "Load")
    {
      // --- Save/Load buttons if roll mouse over it will show a light colour ---
      if (isRollOver)
      {
        fill(40, 100, 180);
      }
      else 
      {
        fill(50, 120, 200);
      }
    }
    else if (label == "Pause" || label == "Resume")
    {
      if (isRollOver) 
      {
        fill(180, 60, 60);
      }
      else 
      {
        fill(200, 70, 70);
      }
    }
    else 
    {
      // --- Button dark colour ---
      if (isRollOver)
      {
        fill(70, 80, 90);
      }
      else 
      {
        fill(50, 60, 70);
      }
    }

    // --- Button rectangle ---
    rect(x, y, w, h, 8);

    textAlign(CENTER, CENTER); 
    textSize(18); 
    
    // --- Text on the buttom ---
    fill(250); 
    text(label, x + w/2, y + h/2 - 2); 
  }
  boolean isClicked(float mx, float my) 
  { 
    if( mx > x && mx < x+w && my > y && my < y+h)
    {
      return true;
    }
    else
    {
      return false;
    }
  }
} 
