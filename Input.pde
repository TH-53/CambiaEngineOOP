public class Input {

  public Input() {
  }

  public ArrayList<String> actions = new ArrayList<String>();
  public boolean click = false;
  public boolean ctrl = false;
  public boolean active = true;

  public boolean Up = false;
  public boolean Down = false;
  public boolean Left = false;
  public boolean Right = false;
  public boolean Jump = false;
  public boolean Action = false;

  public void KeyPress() {
    if (active) {
      switch(key) {
        case 'w':
          actions.add("UP");
          Up = true;
          break;
        case 'd':
          actions.add("RIGHT");
          Right = true;
          break;
        case 'a':
          actions.add("LEFT");
          Left = true;
          break;
        case 's':
          actions.add("DOWN");
          Down = true;
          break;
        case ' ':
          Jump = true;
          break;
        case 'e':
          actions.add("ACTION");
          Action = true;
          break;
      }
      switch(keyCode) {
        //case SPACE: actions.add("UP");
        case UP:
          actions.add("UP");
          Up = true;
          break;
        case RIGHT:
          actions.add("RIGHT");
          Right = true;
          break;
        case LEFT:
          actions.add("LEFT");
          Left = true;
          break;
        case DOWN:
          actions.add("DOWN");
          Down = true;
          break;
        case CONTROL:
          ctrl = true;
          break;
      }
    }
  }

  public void KeyRelease() {
    if (active) {
      switch(key) {
        case 'w':
          actions.remove("UP");
          Up = false;
          break;
        case 'd':
          actions.remove("RIGHT");
          Right = false;
          break;
        case 'a':
          actions.remove("LEFT");
          Left = false;
          break;
        case 's':
          actions.remove("DOWN");
          Down = false;
          break;
        case ' ':
          Jump = false;
          break;
        case 'e':
          actions.remove("ACTION");
          Action = false;
          break;
      }
      switch(keyCode) {
        //case SPACE: actions.remove("UP");
        case UP:
          actions.remove("UP");
          Up = false;
          break;
        case RIGHT:
          actions.remove("RIGHT");
          Right = false;
          break;
        case LEFT:
          actions.remove("LEFT");
          Left = false;
          break;
        case DOWN:
          actions.remove("DOWN");
          Down = false;
          break;
        case CONTROL:
          ctrl = false;
          break;
      }
    }
  }

  public void MousePress() {
    if (active) {
      if (!click) {
        click = true;
      }
    }
  }

  public void MouseRelease() {
    if (active) {
      if (click) {
        click = false;
      }
    }
  }
}
