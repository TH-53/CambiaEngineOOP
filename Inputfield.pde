public class Inputfield extends Component {

  private GameObject relatedGameObject;
  public Transform transform;
  public Vector2 corner;
  public PShape shape;
  public String value = "";
  public color tint = color(100);
  public String state = "none";
  public boolean onlyNumbers;
  public boolean requireEnter = true;
  public boolean replaceValue;
  public boolean keepValue;
  public String purpose = "none";
  public String connectedVarType = "none";
  public String connectedVarString;
  public float connectedVarFloat;
  public float connectedVarInt;
  //public var connectectVar;
  private boolean startTyping = true;
  public boolean hovered;
  public boolean clicked;
  public boolean selected;
  public String entered = "";
  boolean hightlight = true;
  public boolean sended = false;

  public Inputfield(float x, float y, float sx, float sy) {
    //inputfields.add(this);
    this.transform = new Transform();  // Initialize transform
    corner = new Vector2(x - sx/2, y -sy/2);
    transform.position.x = x;
    transform.position.y = y;
    transform.scale.x = sx;
    transform.scale.y = sy;
    rect(transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
  }

  public Inputfield(float x, float y, float sx, float sy, color tint) {
    //inputfields.add(this);
    this.transform = new Transform();  // Initialize transform
    corner = new Vector2(x - sx/2, y -sy/2);
    transform.position.x = x;
    transform.position.y = y;
    transform.scale.x = sx;
    transform.scale.y = sy;
    this.tint = tint;
    fill(tint);
    rect(transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
  }

  public Inputfield(PShape shape, float x, float y, float sx, float sy) {
    //inputfields.add(this);
    this.shape = shape;
    this.transform = new Transform();  // Initialize transform
    corner = new Vector2(x - sx/2, y -sy/2);
    transform.position.x = x;
    transform.position.y = y;
    transform.scale.x = sx;
    transform.scale.y = sy;
    shape(this.shape, transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
  }

  public boolean hovering(Transform other) {

    if (corner.x + this.transform.scale.x > other.position.x &&
      corner.x < other.position.x + other.scale.x &&
      corner.y + this.transform.scale.y > other.position.y &&
      corner.y < other.position.y + other.scale.y) {

      hovered = true;
      state = "hovering";
      return true;
    } else {
      return false;
    }
  }

  public boolean hovering() {

    if (corner.x + this.transform.scale.x > mouseX &&
      corner.x < mouseX &&
      corner.y + this.transform.scale.y > mouseY &&
      corner.y < mouseY) {

      hovered = true;
      state = "hovering";
      return true;
    } else {
      return false;
    }
  }

  public boolean exit(Transform other) {

    if (!hovering(other) && hovered) {
      hovered = false;
      state = "none";
      return true;
    } else {
      return false;
    }
  }

  public void KeyPress(String input) {
    if (selected) {
      if (input == "§**BACKSPACE**§") {
        if (value.length() > 0) {
          value = value.substring(0, value.length()-1);
        }
      } else if (input == "§**DELETE**§") {
        //nothing
      } else if (input == "§**ENTER**§") {
        Send();
      } else if (onlyNumbers) {
        if (replaceValue && startTyping) {
          startTyping = false;
          value = "";
        }
        switch (input) {
          case 0 + "" :
            value += input;
            break;
          case 1 + "" :
            value += input;
            break;
          case 2 + "" :
            value += input;
            break;
          case 3 + "" :
            value += input;
            break;
          case 4 + "" :
            value += input;
            break;
          case 5 + "" :
            value += input;
            break;
          case 6 + "" :
            value += input;
            break;
          case 7 + "" :
            value += input;
            break;
          case 8 + "" :
            value += input;
            break;
          case 9 + "" :
            value += input;
            break;
        }
      } else {
        value += input;
      }
    }
    Update();
    println(value+selected);
  }

  public void Send() {
    println("Send");
    sended = true;
    startTyping = true;
    entered = value;
    if (!keepValue) {
      value = "";
    }
  }

  public void Update() {
    corner = new Vector2(transform.position.x - transform.scale.x/2, transform.position.y -transform.scale.y/2);

    if (!hovering()) {
      if (input.click) {
        clicked = true;
      } else if (clicked) {
        clicked = false;
        if (selected) {
          selected = false;
          if (!requireEnter) {
            Send();
          }
        }
      }
    }

    textAlign(CENTER, CENTER);
    if (this.shape != null) {
      if (selected) {

        if (hovering()) {
          //startTyping = true;
          print("selected");
          shape(this.shape, transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
          fill(255, 255, 255, 100);
          rect(transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
          fill(0, 0, 0);
          textSize(transform.scale.y * 0.8);
          text(value, transform.position.x * 1.03, transform.position.y + transform.scale.y * 0.7);
          fill(255, 255, 255);
          hightlight = false;

          if (input.click) {
            clicked = true;
          } else if (clicked) {
            clicked = false;
            if (selected) {
              selected = false;
            } else {
              selected = true;
            }
          }
        }
      } else {
        if (!requireEnter && value != "") {
          /*println("Send0");
          Send();*/
        }
        shape(this.shape, transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
        fill(0, 0, 0);
        textSize(transform.scale.y * 0.8);
        text(value, transform.position.x, transform.position.y);
        fill(255, 255, 255);
        hightlight = true;
      }
    } else {
      if (hovering()) {
        //startTyping = true;
        fill(100, 100, 100);
        rect(transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
        fill(255, 255, 255, 100);
        rect(transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
        fill(0, 0, 0);
        textSize(transform.scale.y * 0.8);
        text(value, transform.position.x, transform.position.y);
        
        if (input.click) {
          clicked = true;
        } else if (clicked) {
          clicked = false;
          if(selected){
            selected = false;
          }else{
            selected = true;
          }
        }

        /*if (!input.click && clicked) {
          if(selected){
            selected = false;
          }else{
            selected = true;
          }
        }*/
        
    
      } else {
        if(!requireEnter && value != ""){
          /*println("Send0");
          Send();*/
        }
        fill(tint);
        rect(transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
        fill(0, 0, 0);
        textSize(transform.scale.y * 0.8);
        text(value, transform.position.x, transform.position.y);
        fill(100, 100, 100);
      }
    }
  }
}
