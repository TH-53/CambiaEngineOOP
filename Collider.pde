public class Collider {

  public boolean collisionEntered = false;
  private GameObject relatedGameObject;
  public Transform transform = new Transform();
  public BoxCollider2D boxCollider;
  public CircleCollider2D circleCollider;
  public String type = "none";

  public String name = "null";

  public boolean isTrigger;
  public boolean active = true;

  public boolean leftEdgeCollision = true;
  public boolean rightEdgeCollision = true;
  public boolean topEdgeCollision = true;
  public boolean bottomEdgeCollision = true;
  public boolean snapBack = true;

  public float friction = 0;
  public float bouncyness = 0;

  //Constructors

  public Collider() {
  }

  public Collider(GameObject gameObject) {
    removeCollider();
    type = "box";
    print(90);
    this.relatedGameObject = gameObject;
    transform = relatedGameObject.transform;
    //Setting up BoxCollider
    boxCollider = new BoxCollider2D(gameObject);
    boxCollider.leftEdgeCollision = leftEdgeCollision;
    boxCollider.rightEdgeCollision = rightEdgeCollision;
    boxCollider.topEdgeCollision = topEdgeCollision;
    boxCollider.bottomEdgeCollision = bottomEdgeCollision;
    boxCollider.snapBack = snapBack;
    boxCollider.friction = friction;
    boxCollider.bouncyness = bouncyness;
  }

  public Collider(GameObject gameObject, String type) {
    //removeCollider();
    this.type = type;
    this.relatedGameObject = gameObject;
    transform = relatedGameObject.transform;
    this.name = relatedGameObject.name;
    //Setting up BoxCollider/CircleCollider
    switch(type) {
    case "box":
      this.boxCollider = new BoxCollider2D(gameObject);
      boxCollider.leftEdgeCollision = leftEdgeCollision;
      boxCollider.rightEdgeCollision = rightEdgeCollision;
      boxCollider.topEdgeCollision = topEdgeCollision;
      boxCollider.bottomEdgeCollision = bottomEdgeCollision;
      boxCollider.snapBack = snapBack;
      boxCollider.friction = friction;
      boxCollider.bouncyness = bouncyness;
      break;
    case "circle":
      this.circleCollider = new CircleCollider2D(gameObject);
      circleCollider.leftEdgeCollision = leftEdgeCollision;
      circleCollider.rightEdgeCollision = rightEdgeCollision;
      circleCollider.topEdgeCollision = topEdgeCollision;
      circleCollider.bottomEdgeCollision = bottomEdgeCollision;
      circleCollider.snapBack = snapBack;
      circleCollider.friction = friction;
      circleCollider.bouncyness = bouncyness;
      gameObject.collider = circleCollider;
      break;
    }
  }

  //Setter

  public void setCollider(GameObject gameObject, String type){
    removeCollider();
    //Setting up BoxCollider/CircleCollider
    switch(type) {
    case "box":
      boxCollider = new BoxCollider2D(gameObject);
      boxCollider.leftEdgeCollision = leftEdgeCollision;
      boxCollider.rightEdgeCollision = rightEdgeCollision;
      boxCollider.topEdgeCollision = topEdgeCollision;
      boxCollider.bottomEdgeCollision = bottomEdgeCollision;
      boxCollider.snapBack = snapBack;
      boxCollider.snapBack = isTrigger;
      boxCollider.friction = friction;
      gameObject.collider = boxCollider;
    case "circle":
      circleCollider = new CircleCollider2D(gameObject);
      circleCollider.leftEdgeCollision = leftEdgeCollision;
      circleCollider.rightEdgeCollision = rightEdgeCollision;
      circleCollider.topEdgeCollision = topEdgeCollision;
      circleCollider.bottomEdgeCollision = bottomEdgeCollision;
      circleCollider.snapBack = snapBack;
      circleCollider.snapBack = isTrigger;
      circleCollider.friction = friction;
      circleCollider.bouncyness = bouncyness;
      gameObject.collider = circleCollider;
    }
  }

  public void removeCollider(){
    switch(type) {
    case "box":
      if(boxCollider != null){
        boxCollider.relatedGameObject = null;
        transform = null;
        boxCollider = null;
      }
    case "circle":
      if(circleCollider != null){
        circleCollider.relatedGameObject = null;
        transform = null;
        circleCollider = null;
      }
    }
  }

  public void setTransform(Transform value){
    this.transform = transform;
    switch(type){
      case "box":
        boxCollider.transform = value;
        break;
      case "circle":
        circleCollider.transform = value;
        break;
    }
  }

  public void setLeftEdgeCollision(boolean value){
    this.leftEdgeCollision = value;
    switch(type){
      case "box":
        boxCollider.leftEdgeCollision = value;
        break;
      case "circle":
        circleCollider.leftEdgeCollision = value;
        break;
    }
  }

  public void setRightEdgeCollision(boolean value){
    this.rightEdgeCollision = value;
    switch(type){
      case "box":
        boxCollider.rightEdgeCollision = value;
        break;
      case "circle":
        circleCollider.rightEdgeCollision = value;
        break;
    }
  }

  public void setTopEdgeCollision(boolean value){
    this.topEdgeCollision = value;
    switch(type){
      case "box":
        boxCollider.topEdgeCollision = value;
        break;
      case "circle":
        circleCollider.topEdgeCollision = value;
        break;
    }
  }

  public void setBottomEdgeCollision(boolean value){
    this.bottomEdgeCollision = value;
    //println(gameObject.name);
    switch(type){
      case "box":
        boxCollider.bottomEdgeCollision = value;
        break;
      case "circle":
        circleCollider.bottomEdgeCollision = value;
        break;
    }
  }

  public void setFriction(float value){
    this.friction = value;
    switch(type){
      case "box":
        boxCollider.friction = value;
        break;
      case "circle":
        circleCollider.friction = value;
        break;
    }
  }

  public void setBouncyness(float value){
    this.bouncyness = value;
    switch(type){
      case "box":
        boxCollider.bouncyness = value;
        break;
      case "circle":
        circleCollider.bouncyness = value;
        break;
    }
  }

  public void setSnapBack(boolean value){
    this.snapBack = value;
    switch(type){
      case "box":
        boxCollider.snapBack = value;
        break;
      case "circle":
        circleCollider.snapBack = value;
        break;
    }
  }

  public void setIsTrigger(boolean value){
    this.isTrigger = value;
    switch(type){
      case "box":
        boxCollider.isTrigger = value;
        break;
      case "circle":
        circleCollider.isTrigger = value;
        break;
    }
  }

    public void setActive(boolean value){
    this.active = value;
    switch(type){
      case "box":
        boxCollider.active = value;
        break;
      case "circle":
        circleCollider.active = value;
        break;
    }
  }

  public boolean collisionEnter(GameObject other) {
    return false;
  }


  public void Collision() {
    if(active){
      switch(type){
        case "box":
          boxCollider.Collision();
          break;
        case "circle":
          circleCollider.Collision();
          break;
      }
    }
  }
}
