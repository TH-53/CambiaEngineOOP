public class GameObject extends Object {

  public String name = "null";
  public Transform transform = new Transform();
  private PGraphics pg;

  public ArrayList<String> tags = new ArrayList<String>();
  public String Layer;
  public ArrayList<Component> components = new ArrayList<Component>();
  public GameObject parent;
  public ArrayList<GameObject> children = new ArrayList<GameObject>();
  public color shapeColor = color(255);
  public PShape shape = loadShape("none.svg");
  public String shapeName = "none.svg";
  public Rigidbody2D rb = new Rigidbody2D(this);
  public Collider collider = new Collider(this, "box");
  public String shapeType = "Asset";
  public float lifetime = -1;
  int startTime = millis();

  public boolean active = true;

  public boolean activeSelf() {

    return true;
  }

  public GameObject() {
    gameObjects.add(this);
  }


  public GameObject(String name, PShape shape, Transform transform) {
    gameObjects.add(this);
    this.transform = transform;
    this.shape = shape;
    shape(shape, transform.GetPosition().x, transform.GetPosition().y,
      transform.GetScale().x, transform.GetScale().y);
    this.name = name;
  }

  public GameObject(String name, Transform transform) {
    gameObjects.add(this);
    this.transform = transform;
    this.name = name;
  }


  public GameObject(String name, String shapeType, Transform transform) {
    //Setting up name, Transform, Collider
    this.name = name;
    this.transform = transform;
    collider = new Collider(this, "box");
    println("gO, colltype: " + collider.type);
    //Creating Shape
    PShape s = createShape(RECT, transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
    this.shapeType = shapeType;
    switch(shapeType) {
    case "Point":
      s = createShape(POINT, transform.position.x, transform.position.y);
      break;
    case "Line":
      s = createShape(LINE, transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
      break;
    case "Triangle":
      s = createShape(TRIANGLE, transform.position.x, transform.position.y);
      break;
    case "Quad":
      s = createShape(QUAD, transform.position.x, transform.position.y);
      break;
    case "Rect":
      s = createShape(RECT, transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
      break;
    case "Ellipse":
      s = createShape(ELLIPSE, transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
      break;
    case "None":
      gameObjects.add(this);
      return;
    default :
      gameObjects.add(this);
      this.transform = transform;
      this.shapeName = shapeType;
      //shapeType = "Asset";
      String[] shapeTypeParts = split(shapeType, '.');
      if(shapeTypeParts[1].equals("svg")){
        shape = loadShape(shapeType);
        shape(shape, transform.GetPosition().x + camera.position.x, transform.GetPosition().y + camera.position.y,
        transform.GetScale().x, transform.GetScale().y);
      }else if (shapeTypeParts[1].equals("png")) {
        image(loadImage(shapeType), transform.GetPosition().x + camera.position.x, transform.GetPosition().y + camera.position.y,
        transform.GetScale().x, transform.GetScale().y);
      }
      this.name = name;
      return;
    }
    this.shape = s;
    //Adding GameObject to List and Screen
    gameObjects.add(this);
    shape(shape);
  }

  //The same but with a limited Lifetime | -1 = infinit
  public GameObject(String name, String shapeType, Transform transform, float lifetime) {
    this.name = name;
    this.transform = transform;
    this.lifetime = lifetime;
    //BoxCollider2D b = collider.newBoxCollider(this);
    //collider = collider.newBoxCollider(this);
    collider = new Collider(this, "box");
    println("gO, colltype: " + collider.type);
    gameObjects.add(this);

    PShape s = createShape(RECT, transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
    this.shapeType = shapeType;
    switch(shapeType) {
    case "Point":
      s = createShape(POINT, transform.position.x, transform.position.y);
      break;
    case "Line":
      s = createShape(LINE, transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
      break;
    case "Triangle":
      s = createShape(TRIANGLE, transform.position.x, transform.position.y);
      break;
    case "Quad":
      s = createShape(QUAD, transform.position.x, transform.position.y);
      break;
    case "Rect":
      s = createShape(RECT, transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
      break;
    case "Ellipse":
      s = createShape(ELLIPSE, transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
      break;
    case "None":
      return;
    default :
      gameObjects.add(this);
      this.transform = transform;
      this.shapeName = shapeType;
      //shapeType = "Asset";
      String[] shapeTypeParts = split(shapeType, '.');
      if(shapeTypeParts[1].equals("svg")){
        shape = loadShape(shapeType);
        shape(shape, transform.GetPosition().x + camera.position.x, transform.GetPosition().y + camera.position.y,
        transform.GetScale().x, transform.GetScale().y);
      }else if (shapeTypeParts[1].equals("png")) {
        image(loadImage(shapeType), transform.GetPosition().x + camera.position.x, transform.GetPosition().y + camera.position.y,
        transform.GetScale().x, transform.GetScale().y);
      }
      this.name = name;
      return;
    }
    this.shape = s;
    shape(shape);
  }


  public void AddComponent(String componentType) {
    Component component = new Text(color(255), 10, "Unsupported Type", transform);
    switch(componentType){
      case "Text":
        component = new Text(color(255), 100, "", new Transform(0, 0, 10, 10));
        break;
      case "Button":
        component = new Button(transform.position.x, transform.position.y, transform.scale.x, transform.scale.x);
        break;
      case "Player":
        component = new Player(this);
        break;
      case "Enemy":
        component = new Enemy(this);
        break;
      case "Spawner":
        component = new Spawner(this, 1, 1);
        break;
    }

    component.type = componentType;
    components.add(component);
  }

  public void AddComponent(String componentType, ArrayList<String> frames) {
    Component component = new Text(color(255), 10, "Unsupported Type", transform);
    switch(componentType){
      case "Animation":
        component = new Animation(this, frames, 1);
        break;
    }

    component.type = componentType;
    components.add(component);
  }

  //For later use with Polymorph (maybe)
  public void AddComponent(Component component) {
    //Component component = new Player(this);
    components.add(component);
  }
  

  public void Start() {
    if(active){
      //Component Start
      for (int i = 0; i < components.size(); i++) {
        components.get(i).Start();
      }
      shape(shape);
      pg = createGraphics(int(transform.scale.x), int(transform.scale.y));
    }
  }

  public void Update() {
    if(active){

      //Collision
      collider.Collision();

      //Death after Lifetime
      if(millis() >= startTime + lifetime*1000 && lifetime > -1){
        gameObjects.remove(this);
        //this = null;
      }

      //Updating Transform and Visuals
      transform.GetPosition().x = transform.position.x + rb.velocity.x;                        //Update Position X
      transform.GetPosition().y = transform.position.y + rb.velocity.y;                        //Update Position Y

      UpdateGraphics();

      //Component Update
      for (int i = 0; i < components.size(); i++) {

          switch(components.get(i).type){
            case "Text":
              Text t = (Text)this.components.get(i);
              t.transform = this.transform;
              t.Update();
              break;
            case "Button":
              Button b = (Button)this.components.get(i);
              b.transform = this.transform;
              b.Update();
              break;
            case "Player":
              Player p = (Player)this.components.get(i);
              p.Update();
              break;
          }

          components.get(i).transform = transform;
          components.get(i).Update();
        
      }
    }
  }

  public void KeyPress(String input) {
    if(active){
      //Component KeyPresses
      for (int i = 0; i < components.size(); i++) {
        components.get(i).KeyPress(input);
      }
    }
  }

  public void UpdateGraphics(){
    if(shapeType != "None"){
      if(transform.position.x + transform.scale.x/2 > 0 && transform.position.x - transform.scale.x/2 < width &&
      transform.position.y + transform.scale.y/2 > 0 && transform.position.y - transform.scale.y/2 < width){           //Frustum Culling
        PShape s = createShape(RECT, transform.position.x + camera.position.x, transform.position.y + camera.position.y, transform.scale.x, transform.scale.y);
        //Checking for Component Type
        switch(shapeType) {
          case "Point":
            s = createShape(POINT, transform.position.x + camera.position.x, transform.position.y + camera.position.y);
            break;
          case "Line":
            s = createShape(LINE, transform.position.x + camera.position.x, transform.position.y + camera.position.y, transform.scale.x, transform.scale.y);
            break;
          case "Triangle":
            s = createShape(TRIANGLE, transform.position.x + camera.position.x, transform.position.y + camera.position.y);
            break;
          case "Quad":
            s = createShape(QUAD, transform.position.x + camera.position.x, transform.position.y + camera.position.y);
            break;
          case "Rect":
            s = createShape(RECT, transform.position.x + camera.position.x, transform.position.y + camera.position.y, transform.scale.x, transform.scale.y);
            break;
          case "Ellipse":
            s = createShape(ELLIPSE, transform.position.x + camera.position.x, transform.position.y + camera.position.y, transform.scale.x, transform.scale.y);
            break;
          case "None":
            return;
          default :
            //Checking for File Type 
            //svg -> PShapes -> Less compatability + worse Performance
            //png -> PImage -> More compatability + smoother Performance
            String[] shapeTypeParts = split(shapeType, '.');
            if(shapeTypeParts[1].equals("svg")){
              shape = loadShape(shapeType);
              shape(shape, transform.GetPosition().x + camera.position.x, transform.GetPosition().y + camera.position.y,
              transform.GetScale().x, transform.GetScale().y);
            }else if (shapeTypeParts[1].equals("png")) {
              image(loadImage(shapeType), transform.GetPosition().x + camera.position.x, transform.GetPosition().y + camera.position.y,
              transform.GetScale().x, transform.GetScale().y);
            }
        }
        //Drawing every non-Asset Shapes
        if(shapeType.equals("Point") || shapeType.equals("Line") || shapeType.equals("Triangle") || shapeType.equals("Quad") || shapeType.equals("Rect") || shapeType.equals("Ellipse")){
          shape = s;
          fill(shapeColor);
          shape(shape);
        }
      }
    }
  }
}
