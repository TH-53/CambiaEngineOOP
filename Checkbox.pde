public class Checkbox extends Component {

  public Transform transform = new Transform();
  Vector2 corner;
  public boolean value = false;
  public Text text;
  public String purpose = "none";

  private boolean clicked = true;


  public Checkbox(Transform transform, Text text) {
    this.transform.position.x = transform.position.x;
    this.transform.position.y = transform.position.y;
    this.transform.scale.x = transform.scale.x;
    this.transform.scale.y = transform.scale.y;
    corner = new Vector2(transform.position.x - transform.scale.x/2, transform.position.y - transform.scale.y/2);
    shape(loadShape("emptyIcon.svg"), transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
    text.transform = transform;
    text.transform.position.x += 15;
    //text.transform.position.y += 22;
    this.text = text;
  }

  public boolean hovering() {

    if (corner.x + this.transform.scale.x > mouseX &&
      corner.x < mouseX &&
      corner.y + this.transform.scale.y > mouseY &&
      corner.y < mouseY) {
      return true;
    } else {
      return false;
    }
  }

  public void Update() {


    if (hovering()) {
      if (input.click) {
        if (!clicked) {
          clicked = true;
          if (!value) {
            value = true;
          } else {
            value = false;
          }
        }
      } else {
        clicked = false;
      }
    }

    if (!value) {
      shape(loadShape("emptyIcon.svg"), transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
    } else {
      shape(loadShape("checkmark.svg"), transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
    }
    textAlign(LEFT, CENTER);
    text.transform.position = new Vector2(transform.position.x +15, transform.position.y);
    text.Update();
    textAlign(CENTER, CENTER);
  }
}
