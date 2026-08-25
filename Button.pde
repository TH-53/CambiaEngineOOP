public class Button extends Component {

  private GameObject relatedGameObject;
  public Transform transform;
  public Vector2 corner;
  public PShape shape;
  public String name = "button";
  public String state = "none";
  public String purpose = "none";
  public boolean hovered;
  public boolean click = false;
  public boolean selected;
  public boolean hightlight = false;
  public String type = "engine";
  public color tint = color(255);

  public Text text;

  private boolean clicked = true;

  public Button(float x, float y, float sx, float sy) {
    this.transform = new Transform(x, y, sx, sy);  // Initialize transform
    this.corner = new Vector2(transform.position.x - transform.scale.x/2, transform.position.y - transform.scale.y/2);  // Initialize corner
    transform.position.x = x;
    transform.position.y = y;
    transform.scale.x = sx;
    transform.scale.y = sy;

    fill(255);
    rect(transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
  }
  

  public Button(PShape shape, float x, float y, float sx, float sy) {
    //buttons.add(this);
    this.shape = shape;
    this.transform = new Transform(x, y, sx, sy);  // Initialize transform
    this.corner = new Vector2(transform.position.x - transform.scale.x/2, transform.position.y - transform.scale.y/2);  // Initialize corner
    transform.position.x = x;
    transform.position.y = y;
    transform.scale.x = sx;
    transform.scale.y = sy;

    fill(255);
    shape(this.shape, transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
  }

  public Button(float x, float y, float sx, float sy, Text text) {
    this.transform = new Transform(x, y, sx, sy);  // Initialize transform
    this.corner = new Vector2(transform.position.x - transform.scale.x/2, transform.position.y - transform.scale.y/2);  // Initialize corner
    transform.position.x = x;
    transform.position.y = y;
    transform.scale.x = sx;
    transform.scale.y = sy;
    text.transform.position.x = transform.position.x + transform.scale.x/2;
    text.transform.position.y = transform.position.y + transform.scale.y/2;
    text.offset.x = 0;
    this.text = text;

    fill(255);
    rect(transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
  }

  public Button(float x, float y, float sx, float sy, color tint, Text text) {
    this.transform = new Transform(x, y, sx, sy);  // Initialize transform
    this.corner = new Vector2(transform.position.x - transform.scale.x/2, transform.position.y - transform.scale.y/2);  // Initialize corner
    this.tint = tint;
    transform.position.x = x;
    transform.position.y = y;
    transform.scale.x = sx;
    transform.scale.y = sy;
    text.transform.position.x = transform.position.x + transform.scale.x/2;
    //text.transform.position.y = transform.position.y + transform.scale.y/2;
    this.text = text;

    fill(255);
    rect(transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
  }

  public void AddText(Text text){
    text.transform.position = transform.position;
    this.text = text;
  }

  public boolean hovering(Transform other) {

    if (this.corner.x + this.transform.scale.x > other.position.x - other.scale.x/2 &&
      this.corner.x < (other.position.x - other.scale.x/2) + other.scale.x &&
      this.corner.y + this.transform.scale.y > other.position.y - other.scale.y/2 &&
      this.corner.y < (other.position.y - other.scale.y/2) + other.scale.y) {

      hovered = true;
      state = "hovering";
      print("hover");
      return true;
    } else {
      return false;
    }
  }

  public boolean hovering() {

    if (this.corner.x + this.transform.scale.x > mouseX &&
      this.corner.x < mouseX &&
      this.corner.y + this.transform.scale.y > mouseY &&
      this.corner.y < mouseY) {

      hovered = true;
      state = "hovering";
      //print("hover");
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

  public void Update() {
      if (this.shape != null) {
      if (hovering()) {
          //image(shape, 0,0);
          //tint(255, 255, 255, 100);
          shape(this.shape, transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
          fill(255, 255, 255, 100);
          rect(transform.position.x, transform.position.y, transform.scale.x * 0.9, transform.scale.y * 0.9);
          fill(255, 255, 255);

          if(input.click){
            if(!clicked){
              clicked = true;
              print("click");
              click = true;
            }
          }else{
            clicked = false;
          }
      } else {
        shape(this.shape, transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
      }
    } else {
      if (hovering()) {
        fill(100);
        rect(transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
        fill(200, 200, 200, 100);
        rect(transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
        fill(200, 200, 200);

          if(input.click){
            if(!clicked){
              clicked = true;
              print("click");
              click = true;
            }
          }else{
            clicked = false;
          }
      } else {
        fill(tint);
        rect(transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
      }
    }
    if(text != null){
      /*text.transform.position.x = transform.position.x + transform.scale.x/2/2;*/
      text.transform.position.y = transform.position.y;
      text.Update();
    }

    if(hightlight){
      fill(150, 150, 150, 100);
      rect(transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
    }

  }
}
