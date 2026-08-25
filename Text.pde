public class Text extends Component {

  public String content;
  public GameObject gameObject;
  public Transform transform = new Transform();
  public int textSize = 10;
  public color tint = color(255);
  public boolean outline;
  public boolean typeEffect;
  public boolean shakeEffect;
  public Vector2 offset = new Vector2(-1, 0);
  int character = 0;

  public Text(color tint, int textSize, String content, Transform transform, Vector2 offset) {
    this.transform.position.x = transform.position.x;
    this.transform.position.y = transform.position.y;
    this.transform.scale.x = transform.scale.x;
    this.transform.scale.y = transform.scale.y;
    this.content = content;
    this.textSize = textSize;
    this.tint = tint;
    this.offset = offset;
    fill(tint);
    textSize(textSize);
    if (!typeEffect) {
      text(content, transform.position.x, transform.position.y);
    } else {
      new Wait(0.3, "TypingText");
    }

    if (outline) {
      fill(0);
      textSize(textSize + 10);
      text(content, transform.position.x, transform.position.y);
    }
  }

  public Text(color tint, int textSize, String content, Transform transform) {
    this.transform.position.x = transform.position.x;
    this.transform.position.y = transform.position.y;
    this.transform.scale.x = transform.scale.x;
    this.transform.scale.y = transform.scale.y;
    this.content = content;
    this.textSize = textSize;
    this.tint = tint;
    fill(tint);
    textSize(textSize);
    if (!typeEffect) {
      text(content, transform.position.x, transform.position.y);
    } else {
      new Wait(0.3, "TypingText");
    }
    if (outline) {
      fill(0);
      textSize(textSize + 10);
      text(content, transform.position.x, transform.position.y);
    }
  }

  public Text(int textSize, String content, Transform transform) {
    this.transform.position.x = transform.position.x;
    this.transform.position.y = transform.position.y;
    this.transform.scale.x = transform.scale.x;
    this.transform.scale.y = transform.scale.y;
    this.content = content;
    this.textSize = textSize;
    fill(tint);
    textSize(textSize);
    if (!typeEffect) {
      text(content, transform.position.x, transform.position.y);
    } else {
      new Wait(0.3, "TypingText");
    }
    if (outline) {
      fill(0);
      textSize(textSize + 10);
      text(content, transform.position.x, transform.position.y);
    }
  }

  public Text(int textSize, String content, Transform transform, int connectedVar) {
    this.transform.position.x = transform.position.x;
    this.transform.position.y = transform.position.y;
    this.transform.scale.x = transform.scale.x;
    this.transform.scale.y = transform.scale.y;
    this.content = content;
    this.textSize = textSize;
    fill(tint);
    textSize(textSize);
    if (!typeEffect) {
      text(content, transform.position.x, transform.position.y);
    } else {
      new Wait(0.3, "TypingText");
    }
    if (outline) {
      fill(0);
      textSize(textSize + 10);
      text(content, transform.position.x, transform.position.y);
    }
  }

  public Text(color tint, int textSize, String content, float x, float y, float sx, float sy) {
    transform.position.x = x;
    transform.position.y = y;
    transform.scale.x = sx;
    transform.scale.y = sy;
    this.content = content;
    this.textSize = textSize;
    this.tint = tint;
    fill(tint);
    textSize(textSize);
    if (!typeEffect) {
      text(content, transform.position.x, transform.position.y);
    } else {
      new Wait(0.3, "TypingText");
    }
    if (outline) {
      fill(0);
      textSize(textSize + 10);
      text(content, transform.position.x, transform.position.y);
    }
  }

  public void Start() {
  }

  public void Update() {
    switch (int(offset.x)) {
    case 0:
      switch(int(offset.y)) {
      case 0:
        textAlign(CENTER, CENTER);
        break;
      case -1:
        textAlign(CENTER, TOP);
        break;
      case 1:
        textAlign(CENTER, BOTTOM);
        break;
      }
      break;
    case -1:
      switch(int(offset.y)) {
      case 0:
        textAlign(LEFT, CENTER);
        break;
      case -1:
        textAlign(LEFT, TOP);
        break;
      case 1:
        textAlign(LEFT, BOTTOM);
        break;
      }
      break;
    case 1:
      switch(int(offset.y)) {
      case 0:
        textAlign(RIGHT, CENTER);
        break;
      case -1:
        textAlign(RIGHT, TOP);
        break;
      case 1:
        textAlign(RIGHT, BOTTOM);
        break;
      }
    }
    fill(tint);
    textSize(textSize);
    if (typeEffect) {
      /*for (Wait wait : waitJobs) {
        if (millis() >= wait.startTime + wait.waitTime *1000) {
          //waitJobs.remove(wait);
          if (wait.id.equals("TypingText")) {
            text(content.charAt(character)+"", transform.position.x, transform.position.y);
            character++;
            //new Wait(0.3, "TypingText");
          }
          else {
            return;
          }
        }
      }*/
    } else {
      text(content, transform.position.x, transform.position.y);
    }

    if (outline) {
      fill(100);
      textSize(textSize + 5);
      for (int i = 0; i < content.length(); i++) {
        textSize(textSize + 10);
        text(content.toCharArray()[i], transform.position.x +i*20, transform.position.y + 5);
      }
      //textSize(textSize + 10);
      //text(content, transform.position.x -10, transform.position.y +5);
    }
  }

  public void UpdateText(String content) {
    this.content = content;
    switch (int(offset.x)) {
    case 0:
      switch(int(offset.y)) {
      case 0:
        textAlign(CENTER, CENTER);
        break;
      case -1:
        textAlign(CENTER, TOP);
        break;
      case 1:
        textAlign(CENTER, BOTTOM);
        break;
      }
      break;
    case -1:
      switch(int(offset.y)) {
      case 0:
        textAlign(LEFT, CENTER);
        break;
      case -1:
        textAlign(LEFT, TOP);
        break;
      case 1:
        textAlign(LEFT, BOTTOM);
        break;
      }
      break;
    case 1:
      switch(int(offset.y)) {
      case 0:
        textAlign(RIGHT, CENTER);
        break;
      case -1:
        textAlign(RIGHT, TOP);
        break;
      case 1:
        textAlign(RIGHT, BOTTOM);
        break;
      }
    }
    fill(tint);
    textSize(textSize);
    text(content, transform.position.x, transform.position.y);
    if (outline) {
      fill(0);
      textSize(textSize + 10);
      text(content, transform.position.x, transform.position.y);
    }
  }
}
