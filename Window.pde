public class Window extends Component {

  public Transform transform;
  public ArrayList<Text> texts = new ArrayList<Text>();
  public ArrayList<Button> buttons = new ArrayList<Button>();
  public ArrayList<Inputfield> inputfields = new ArrayList<Inputfield>();
  public ArrayList<Checkbox> checkboxes = new ArrayList<Checkbox>();
  public ArrayList<Graphic> graphics = new ArrayList<Graphic>();
  public int type = MODE_ENGINE;
  public color tint = color(0);


  //Contructors
  public Window(color tint, float x, float y, float sx, float sy) {
    switch(mode) {
    case MODE_ENGINE:
      type = MODE_ENGINE;
      break;
    case MODE_PLAY:
      type = MODE_PLAY;
      break;
    }
    this.transform = new Transform();  // Initialize transform
    transform.position.x = x + sx/2;
    transform.position.y = y + sy/2;
    transform.scale.x = sx;
    transform.scale.y = sy;

    fill(tint);
    rect(transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
  }

  public Window(color tint, float x, float y, float sx, float sy, int type) {
    switch(type) {
    case MODE_PLAY:
      if (mode == MODE_PLAY) {
      }
      break;
    case MODE_ENGINE:
      if (mode == MODE_ENGINE) {
        fill(tint);
        rect(x, y, sx, sy);
      }
      break;
    }
  }

  //Adding UI Elements
  public void addButton(String name, PShape shape, float x, float y, float sx, float sy) {
    Button button = new Button(shape, x, y, sx, sy);
    button.name = name;
    this.buttons.add(button);
  }

  public void addButton(String name, color tint, float x, float y, float sx, float sy) {
    Button button = new Button(x, y, sx, sy, tint, new Text(color(250), int(sy), name, new Transform(), new Vector2(0, 0)));
    button.name = name;
    this.buttons.add(button);
  }

  public void addButton(String name, float x, float y, float sx, float sy) {
    Button button = new Button(x, y, sx, sy);
    button.name = name;
    this.buttons.add(button);
  }

  //Utility Method for in Window Check
  public boolean inWindow(Transform other) {
    if (other.position.x + other.scale.x/2 > transform.position.x - transform.scale.x/2 &&
      other.position.x - other.scale.x/2 < transform.position.x + transform.scale.x/2 &&
      other.position.y + other.scale.y/2 > transform.position.y - transform.scale.y/2 &&
      other.position.y - other.scale.y/2 > transform.position.y + transform.scale.y/2) {
      return true;
    } else {
      return false;
    }
  }

  public void Update() {
    //Updating Every UI Element
    fill(tint);
    rect(transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
    for (Text ui : texts) {
      ui.Update();
    }
    for (Button ui : buttons) {
      ui.Update();
    }
    for (Inputfield ui : inputfields) {
      ui.Update();
    }
    for (Checkbox ui : checkboxes) {
      ui.Update();
    }
  }
}
