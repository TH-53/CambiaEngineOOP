//Engine Lists
public static ArrayList<GameObject> gameObjects = new ArrayList<GameObject>();
public static ArrayList<Category> categorys = new ArrayList<Category>();
public static ArrayList<Wait> waitJobs = new ArrayList<Wait>();
public ArrayList<GameObject> selectedGameObjects = new ArrayList<GameObject>();
public ArrayList<GameObject> part0GameObjects = new ArrayList<GameObject>();
public ArrayList<GameObject> part1GameObjects = new ArrayList<GameObject>();

//Ispector UI
public static ArrayList<Text> engineTexts = new ArrayList<Text>();
public static ArrayList<Button> engineButtons = new ArrayList<Button>();
public static ArrayList<Inputfield> engineInputfields = new ArrayList<Inputfield>();
public static ArrayList<Checkbox> engineCheckboxes = new ArrayList<Checkbox>();

//Engine Variables
String activeScene = "scene0";
GameObject selectedGameObject;

JSONObject config = new JSONObject();
JSONObject scene = new JSONObject();

public final int MODE_ENGINE = 0;
public final int MODE_PLAY = 1;
public int mode = MODE_ENGINE;
boolean colliderBounds = false;
boolean inspectorChanged = false;
boolean categoryChanged = false;
boolean addComponentUI = false;
boolean addComponent = false;

color backgroundColor = #4FB6F5;

//EngineUI Objects
Window toolbar;
Window hirachy;
Window inspector;
Window files;
Transform preview = new Transform();

Button addComponentButton;
Window details = null;

Vector2 screenSize;
Vector2 previewScale = new Vector2(1, 1);
int zoom;
Vector2 movedDistance = new Vector2(0, 0);
int time = 0;

Transform transform = new Transform();
Transform transform1 = new Transform();
Transform camera = new Transform();

public Input input = new Input();
public GameController gameController = new GameController();

void InitEngine() {
  mode = MODE_ENGINE;

  //Settings
  if (loadJSONObject("data/config.json") != null) {
    config = loadJSONObject("data/config.json");
  } else {
    config = new JSONObject();
    config.setFloat("Width", screenSize.x);
    config.setFloat("Height", screenSize.y);
    saveJSONObject(config, "data/config.json");
  }

  //Toolbar
  fill(0);
  toolbar = new Window(color(0), 0, 0, width, height / 20);
  toolbar.addButton("play", loadShape("PlayButton.svg"), width / 2 - (height / 20 / 1.2 + height / 20 / 10) + (height / 20 / 1.2)/2, (height / 20 / 10) + (height / 20 / 1.2)/2, height / 20 / 1.2, height / 20 / 1.2);
  toolbar.addButton("stop", loadShape("PauseButton.svg"), width / 2 + (height / 20 / 10) + (height / 20 / 1.2)/2, (height / 20 / 10) + (height / 20 / 1.2)/2, height / 20 / 1.2, height / 20 / 1.2);
  Inputfield iF = new Inputfield(width/1.5, height / 20/2, 100, height / 20);
  iF.purpose = "sceneName";
  iF.value = activeScene;
  toolbar.inputfields.add(iF);

  //Hirachy
  fill(0);
  hirachy = new Window(color(0), 0, 0, width / 5, height);
  hirachy.addButton("add", loadShape("AddButton.svg"), 20, 20, 40, 40);
  hirachy.addButton("remove", loadShape("RemoveButton.svg"), 70, 20, 40, 40);
  hirachy.addButton("addCategory", loadShape("AddButton.svg"), 20, 60, 30, 30);
  hirachy.inputfields.add(new Inputfield(95, 62, 100, 20));
  hirachy.addButton("removeCategory", loadShape("RemoveButton.svg"), 170, 60, 30, 30);

  //Inspector
  fill(0);
  inspector = new Window(color(0), width - width / 5, 0, width / 5, height);

  //3rd Window
  fill(0);
  files = new Window(color(0), 0, height - height / 3, width, height / 3);
  files.texts.add(new Text(color(250, 0, 0), 50, "Press      up in the Toolbar to Play", new Transform(files.transform.position.x - files.transform.scale.x/5, files.transform.position.y - files.transform.scale.y/2.5, 10, 10)));
  files.graphics.add(new Graphic(loadImage("PlayButton.png"), new Transform(files.transform.position.x + 140 - files.transform.scale.x/5, files.transform.position.y - files.transform.scale.y/2.5, 35, 35)));
  
  files.texts.add(new Text(color(250), 40, "Steuerung:", new Transform(files.transform.position.x - files.transform.scale.x/3.5, files.transform.position.y - files.transform.scale.y/4, 10, 10)));
  files.texts.add(new Text(color(250), 30, "Bewegung - WASD", new Transform(files.transform.position.x - files.transform.scale.x/5, files.transform.position.y - files.transform.scale.y/8, 10, 10)));
  files.texts.add(new Text(color(250), 30, "Springen - SPACE", new Transform(files.transform.position.x - files.transform.scale.x/30, files.transform.position.y - files.transform.scale.y/8, 10, 10)));
  files.texts.add(new Text(color(250), 30, "Prespektivenwechsel - E", new Transform(files.transform.position.x + files.transform.scale.x/8, files.transform.position.y - files.transform.scale.y/8, 10, 10)));
  files.graphics.add(new Graphic(loadImage("WASD.png"), new Transform(files.transform.position.x - files.transform.scale.x/8, files.transform.position.y + files.transform.scale.y/8, 150, 100)));
  files.graphics.add(new Graphic(loadImage("Spacekey.png"), new Transform(files.transform.position.x + files.transform.scale.x/28, files.transform.position.y + files.transform.scale.y/8, 250, 80)));
  files.graphics.add(new Graphic(loadImage("Ekey.png"), new Transform(files.transform.position.x + files.transform.scale.x/5, files.transform.position.y + files.transform.scale.y/8, 100, 100)));

  //Claculating Preview Size and loading GameObjects
  preview.scale = new Vector2(width - (inspector.transform.scale.x + hirachy.transform.scale.x), height - (files.transform.scale.y + toolbar.transform.position.y));
  preview.position = new Vector2(hirachy.transform.position.x + hirachy.transform.scale.x/2 + preview.scale.x/2, toolbar.transform.position.y + toolbar.transform.scale.y/2 + preview.scale.y/2);

  previewScale.x = screenSize.x / preview.scale.x;
  previewScale.y = screenSize.y / preview.scale.y;

  InitializeScene();
  if(gameObjects.size() <= 0){
    new GameObject("gO", "Rect", new Transform(width/2, height/2, 20, 20));
  }

  //selecting first GameObject & Loading Hirachy and Inspector
  selectedGameObject = gameObjects.get(0);
  LoadHirachy();
  LoadInspector();

}

void UpdateEngine() {
  background(backgroundColor);
  for (Button button : toolbar.buttons) {
    if (button.click) {
      if (button.name == "play") {
        //Clearing Hirachy and Inspector
        engineTexts.clear();
        engineButtons.clear();
        engineInputfields.clear();
        engineCheckboxes.clear();
        hirachy.buttons.clear();
        hirachy.inputfields.clear();
        
        //Resetting gOs posisions
        for(GameObject gO : gameObjects){
          gO.transform.position.x += movedDistance.x;
          gO.transform.position.y += movedDistance.y;
        }

        //Starting the Scene
        mode = MODE_PLAY;
        loadGameObjects();
      }
      if (button.name == "stop") {
        mode = MODE_ENGINE;
      }

      button.click = false;
    }
  }

  
  for (Button button : hirachy.buttons) {
    button.Update();

    if (button.click) {
      //Add gO Button
      if (button.name == "add") {
        new GameObject("gO" + (gameObjects.size()-1), "Rect", new Transform(0, 0, 50, 50));
      }
      //Remove gO Button
      if (button.name == "remove") {
        gameObjects.remove(selectedGameObject);
      }
      //Add Category Button
      if (button.name == "addCategory") {
        new Category(hirachy.inputfields.get(0).value);
        hirachy.inputfields.get(0).value = "";
      }
      //Remove Category Button
      if (button.name == "removeCategory") {
        ArrayList<Category> toDelete = new ArrayList<Category>();
        for(Category category : categorys){
          if(category.name.equals(hirachy.inputfields.get(0).value)){
            toDelete.add(category);
          }
          hirachy.inputfields.get(0).value = "";
        }
        for(Category category : toDelete){
          category.Delete();
        }
        toDelete.clear();
      }
      //select gO-Button
      for (GameObject gO : gameObjects) {
        if (gO.name.equals(button.name)) {
          if(input.ctrl){
            selectedGameObjects.add(gO);
            button.hightlight = true;
          }else{
            //select; reset; highlight
            selectedGameObject = gO;
            selectedGameObjects.clear();
            selectedGameObjects.add(selectedGameObject);
            engineTexts.clear();
            engineInputfields.clear();
            engineButtons.clear();
            engineCheckboxes.clear();
            LoadInspector();
            for (Button b : hirachy.buttons) {
              //Remove PREV Highlight
              if (b.hightlight) {
                b.hightlight = false;
              }
              //Highlight
              if (b.name.equals(gO.name)) {
                b.hightlight = true;
              }
            }
          }
        }
      }
      //Click Category Button
      for (Category category : categorys) {
        if (category.name.equals(button.name)) {
          for(GameObject gO : selectedGameObjects){
            if(category.contains(gO)){
              category.Remove(gO);
            }else{
              category.Add(gO);
            }
            categoryChanged = true;
          }
        }
      }

      button.click = false;
    }
  }
  if(categoryChanged){
    categoryChanged = false;
    LoadHirachy();
  }
  if(hirachy.buttons.size() -4 != gameObjects.size() + categorys.size()){
    LoadHirachy();
  }

  for (GameObject gO : gameObjects) {
    //Update GameObject for Preview Rendering
    /*shape(gO.shape, gO.transform.position.x, gO.transform.position.y, gO.transform.scale.x, gO.transform.scale.y);
    if (gO.collider.type == "box") {
      gO.collider.boxCollider.corner = new Vector2(gO.transform.position.x - gO.transform.scale.x/2, gO.transform.position.y - gO.transform.scale.y/2);
    } else if (gO.collider.type == "circle") {
      gO.collider.circleCollider.corner = new Vector2(gO.transform.position.x - gO.transform.scale.x/2, gO.transform.position.y - gO.transform.scale.y/2);
    }*/
    gO.UpdateGraphics();

    //Move GameObjects
    switch(gO.collider.type) {
      case "box":
        if (gO.collider.boxCollider.collisionEnter(new Transform(mouseX, mouseY, 1, 1))) {
          //Select gO-Object
          if (input.click) {
            gO.transform.position = new Vector2(mouseX, mouseY);
            if (gO != selectedGameObject) {
              //select; reset; highlight
              selectedGameObject = gO;
              selectedGameObjects.clear();
              selectedGameObjects.add(selectedGameObject);
              engineTexts.clear();
              engineInputfields.clear();
              engineButtons.clear();
              engineCheckboxes.clear();
              LoadInspector();
              for (Button b : hirachy.buttons) {
                if (b.hightlight) {
                  b.hightlight = false;
                }
                if (b.name.equals(gO.name)) {
                  b.hightlight = true;
                }
              }
            }

          }
        } else if (input.click) {
          //Deselect
        }
        break;
      case "circle":
        if (gO.collider.circleCollider.collisionEnter(new Transform(mouseX, mouseY, 1, 1))) {
          println(gO.name + "hover");
          if (input.click) {
            gO.transform.position = new Vector2(mouseX, mouseY);
          }
        }
        break;
    }
  }

  //Update Collider Bounds
  if(colliderBounds){
    if(selectedGameObject.collider.type == "box"){
      shape(loadShape("ColliderIcon.svg"), selectedGameObject.transform.position.x + selectedGameObject.collider.boxCollider.transform.position.x, 
      selectedGameObject.transform.position.y + selectedGameObject.collider.boxCollider.transform.position.y, 
      selectedGameObject.transform.scale.x * selectedGameObject.collider.boxCollider.transform.scale.x, 
      selectedGameObject.transform.scale.y * selectedGameObject.collider.boxCollider.transform.scale.y);

    }
  }


  toolbar.Update();
  files.Update();
  hirachy.Update();
  inspector.Update();

  for (Text t : engineTexts) {
    t.Update();
  }

  for (Button b : engineButtons) {
    b.Update();
    if(b.click){
      Inputfield i = null;
      Text t = null;
      int tCount = 0;
      if(b.purpose == "removeTag"){
        for(Inputfield iF : engineInputfields){
          if(iF.purpose.equals("engine_tags")){
            i = iF;
          }
        }
        if(i != null){
          for(Text text : engineTexts){
            if(text.content.equals(i.value)){
              t = text;
              continue;
            }
            tCount++;
          }
        }
        if(t != null){
          println(t.content);
          engineTexts.remove(engineTexts.get(tCount));
          inspectorChanged = true;
        }
      }

      if(b.purpose == "colliderBounds"){
        if(colliderBounds){
          colliderBounds = false;
        }else{
          colliderBounds = true;
        }
      }

      if(b.purpose == "addComponent"){
        addComponentUI = true;
      }

      if(b.purpose == "addPlayer"){
        addComponent = true;
        selectedGameObject.AddComponent("Player");
        inspectorChanged = true;
      }
      if(b.purpose == "addText"){
        addComponent = true;
        selectedGameObject.AddComponent("Text");
        inspectorChanged = true;
      }
      if(b.purpose == "addButton"){
        addComponent = true;
        selectedGameObject.AddComponent("Button");
        inspectorChanged = true;
      }
      if(b.purpose == "addEnemy"){
        addComponent = true;
        selectedGameObject.AddComponent("Enemy");
        inspectorChanged = true;
      }
      b.click = false;
    }
  }

  if(addComponentUI){
    addComponentUI = false;
    Button b = engineButtons.get(engineButtons.size()-1);
    println("sizeuI: " + engineButtons.size());

    Button button = new Button(b.transform.position.x, b.transform.position.y, 80, 20, new Text(color(0), 20, "Player", new Transform()));
    button.text.offset = new Vector2(-1, 0);
    button.text.transform.position.x -= 70;
    button.purpose = "addPlayer";
    engineButtons.add(button);
    
    button = new Button(b.transform.position.x, b.transform.position.y +20, 80, 20, new Text(color(0), 20, "Text", new Transform()));
    button.text.offset = new Vector2(-1, 0);
    button.text.transform.position.x -= 70;
    button.purpose = "addText";
    engineButtons.add(button);
    
    button = new Button(b.transform.position.x, b.transform.position.y +40, 80, 20, new Text(color(0), 20, "Button", new Transform()));
    button.text.offset = new Vector2(-1, 0);
    button.text.transform.position.x -= 70;
    button.purpose = "addButton";
    engineButtons.add(button);
    
    button = new Button(b.transform.position.x, b.transform.position.y +60, 80, 20, new Text(color(0), 20, "Enemy", new Transform()));
    button.text.offset = new Vector2(-1, 0);
    button.text.transform.position.x -= 70;
    button.purpose = "addEnemy";
    engineButtons.add(button);
  }
  if(addComponent){
    addComponent = false;
    println("size: " + engineButtons.size());
    /*for(int i = engineButtons.size()-1; i > engineButtons.size()-5; i--){
      engineButtons.remove(i);
    }*/
  }


  for (Checkbox c : engineCheckboxes) {
    switch(c.purpose){
      case "engine_isKinematic":
        selectedGameObject.rb.isKinematic = c.value;
        break;
      case "engine_collActive":
        selectedGameObject.collider.setActive(c.value);
        break;
      case "engine_collIsTrigger":
        selectedGameObject.collider.isTrigger = c.value;
        break;
      case "engine_leftEdgecollision":
        selectedGameObject.collider.leftEdgeCollision = c.value;
        break;
      case "engine_rightEdgecollision":
        selectedGameObject.collider.rightEdgeCollision = c.value;
        break;
      case "engine_topEdgecollision":
        selectedGameObject.collider.topEdgeCollision = c.value;
        break;
      case "engine_bottomEdgecollision":
        selectedGameObject.collider.bottomEdgeCollision = c.value;
        break;
    }
    c.Update();
  }

  for(Inputfield i : hirachy.inputfields){
    i.Update();
  }

  for(Inputfield iF : toolbar.inputfields){
    if(iF.sended){
      switch(iF.purpose){
        case "sceneName":
          activeScene = iF.value;
          break;
      }
    }
    iF.Update();
  }

  for(Text txt : files.texts){
    txt.Update();
  }

  for(Graphic img : files.graphics){
    img.Update();
  }
}

void InitializeScene() {

  gameObjects.clear();
  categorys.clear();

  //Load Save
  if (loadJSONObject("data/"+activeScene+".json") != null) {
    LoadScene(activeScene);
   
  }else{

    //Top View
    Category cat = new Category("Top");

    //Logs
    GameObject gO = new GameObject("log0T", "logTop.png", new Transform(400000, 200, 100, 160));
    cat.Add(gO);
    part0GameObjects.add(gO);
    /*gO = new GameObject("log0T", "logTop.png", new Transform(400, 800, 100, 160));
    cat.Add(gO);
    part0GameObjects.add(gO);
    gO = new GameObject("log0T", "logLong.png", new Transform(700, 450, 100, 850));
    cat.Add(gO);
    part0GameObjects.add(gO);
    gO = new GameObject("log0T", "logLong.png", new Transform(1100, 450, 100, 850));
    cat.Add(gO);
    part0GameObjects.add(gO);
    gO = new GameObject("log0T", "logLong.png", new Transform(1500, 450, 100, 850));
    cat.Add(gO);
    part0GameObjects.add(gO);*/
    


    //Tree
    gO = new GameObject("treeT", "ChistmasTree.png", new Transform(2500, 400, 300, 480));
    cat.Add(gO);

    //WaterPit

    gO = new GameObject("SandEdge0T", "SandEdge.png", new Transform(3300, 100, 50, 200));
    cat.Add(gO);
    part1GameObjects.add(gO);
    gO = new GameObject("SandEdge1T", "SandEdge.png", new Transform(3300, 300, 50, 200));
    cat.Add(gO);
    part1GameObjects.add(gO);
    gO = new GameObject("SandEdge2T", "SandEdge.png", new Transform(3300, 500, 50, 200));
    cat.Add(gO);
    part1GameObjects.add(gO);
    gO = new GameObject("SandEdge3T", "SandEdge.png", new Transform(3300, 700, 50, 200));
    cat.Add(gO);
    part1GameObjects.add(gO);
    gO = new GameObject("SandEdge4T", "SandEdge.png", new Transform(3300, 900, 50, 200));
    cat.Add(gO);
    part1GameObjects.add(gO);
        
    gO = new GameObject("SandEdge5T", "SandEdgeF.png", new Transform(4300, 100, 50, 200));
    cat.Add(gO);
    part1GameObjects.add(gO);
    gO = new GameObject("SandEdge6T", "SandEdgeF.png", new Transform(4300, 300, 50, 200));
    cat.Add(gO);
    part1GameObjects.add(gO);
    gO = new GameObject("SandEdge7T", "SandEdgeF.png", new Transform(4300, 500, 50, 200));
    cat.Add(gO);
    part1GameObjects.add(gO);
    gO = new GameObject("SandEdge8T", "SandEdgeF.png", new Transform(4300, 700, 50, 200));
    cat.Add(gO);
    part1GameObjects.add(gO);
    gO = new GameObject("SandEdge9T", "SandEdgeF.png", new Transform(4300, 900, 50, 200));
    cat.Add(gO);
    part1GameObjects.add(gO);

    //Platforms in Air
    gO = new GameObject("flyingPlatform0T", "PlatformTop.png", new Transform(3400, 400, 200, 200));
    gO.collider.boxCollider.transform.position.y = gO.transform.position.y * 0.17;
    gO.collider.boxCollider.transform.scale.y = 0.3;
    cat.Add(gO);
    part1GameObjects.add(gO);
    Vector2 increment = new Vector2(gO.transform.scale.x/2, gO.transform.scale.y/2);

    gO = new GameObject("flyingPlatform0TBarierL", "None", new Transform(3400 -increment.x, 400, 20, 200));
    cat.Add(gO);
    part1GameObjects.add(gO);
    gO = new GameObject("flyingPlatform0TBarierR", "None", new Transform(3400 +increment.x, 400, 20, 200));
    cat.Add(gO);
    part1GameObjects.add(gO);
    gO = new GameObject("flyingPlatform0TBarierT", "None", new Transform(3400, 400 -increment.y, 200, 20));
    cat.Add(gO);
    part1GameObjects.add(gO);


    gO = new GameObject("flyingPlatform0T", "PlatformTop.png", new Transform(3900, 300, 200, 200));
    gO.collider.boxCollider.transform.position.y = gO.transform.position.y * 0.17;
    gO.collider.boxCollider.transform.scale.y = 0.3;
    cat.Add(gO);
    part1GameObjects.add(gO);
    increment = new Vector2(gO.transform.scale.x/2, gO.transform.scale.y/2);

    gO = new GameObject("flyingPlatform0TBarierL", "None", new Transform(3900 -increment.x, 300, 20, 200));
    cat.Add(gO);
    part1GameObjects.add(gO);
    gO = new GameObject("flyingPlatform0TBarierR", "None", new Transform(3900 +increment.x, 300, 20, 200));
    cat.Add(gO);
    part1GameObjects.add(gO);
    gO = new GameObject("flyingPlatform0TBarierT", "None", new Transform(3900, 300 -increment.y, 200, 20));
    cat.Add(gO);
    part1GameObjects.add(gO);


    gO = new GameObject("flyingPlatform0T", "PlatformTop.png", new Transform(4200, 400, 200, 200));
    gO.collider.boxCollider.transform.position.y = gO.transform.position.y * 0.17;
    gO.collider.boxCollider.transform.scale.y = 0.3;
    cat.Add(gO);
    part1GameObjects.add(gO);
    increment = new Vector2(gO.transform.scale.x/2, gO.transform.scale.y/2);

    gO = new GameObject("flyingPlatform0TBarierL", "None", new Transform(4200 -increment.x, 400, 20, 200));
    cat.Add(gO);
    part1GameObjects.add(gO);
    gO = new GameObject("flyingPlatform0TBarierR", "None", new Transform(4200 +increment.x, 400, 20, 200));
    cat.Add(gO);
    part1GameObjects.add(gO);
    gO = new GameObject("flyingPlatform0TBarierT", "None", new Transform(4200, 400 -increment.y, 200, 20));
    cat.Add(gO);
    part1GameObjects.add(gO);


    //Side View
    cat = new Category("Side");

    //Platforms
      gO = new GameObject("platform0", "Grass.png", new Transform(25, 650, 500, 500));
      gO.tags.add("ground");
      gO.collider.boxCollider.transform.position.y = gO.transform.position.y * 0.002;
      gO.collider.boxCollider.transform.scale.y = 0.9;
      cat.Add(gO);

      gO = new GameObject("platform1", "Grass.png", new Transform(525, 650, 500, 500));
      gO.tags.add("ground");
      gO.collider.boxCollider.transform.position.y = gO.transform.position.y * 0.002;
      gO.collider.boxCollider.transform.scale.y = 0.9;
      cat.Add(gO);

      gO = new GameObject("platform2", "Grass.png", new Transform(1025, 650, 500, 500));
      gO.tags.add("ground");
      gO.collider.boxCollider.transform.position.y = gO.transform.position.y * 0.002;
      gO.collider.boxCollider.transform.scale.y = 0.9;
      cat.Add(gO);

      gO = new GameObject("platform3", "Grass.png", new Transform(1525, 650, 500, 500));
      gO.tags.add("ground");
      gO.collider.boxCollider.transform.position.y = gO.transform.position.y * 0.002;
      gO.collider.boxCollider.transform.scale.y = 0.9;
      cat.Add(gO);

      gO = new GameObject("platform4", "Grass.png", new Transform(2025, 650, 500, 500));
      gO.tags.add("ground");
      gO.collider.boxCollider.transform.position.y = gO.transform.position.y * 0.002;
      gO.collider.boxCollider.transform.scale.y = 0.9;
      cat.Add(gO);

      gO = new GameObject("platform5", "Grass.png", new Transform(2525, 650, 500, 500));
      gO.tags.add("ground");
      gO.collider.boxCollider.transform.position.y = gO.transform.position.y * 0.002;
      gO.collider.boxCollider.transform.scale.y = 0.9;
      cat.Add(gO);

      gO = new GameObject("platform6", "Grass.png", new Transform(3025, 650, 500, 500));
      gO.tags.add("ground");
      gO.collider.boxCollider.transform.position.y = gO.transform.position.y * 0.002;
      gO.collider.boxCollider.transform.scale.y = 0.9;
      cat.Add(gO);

      /*gO = new GameObject("platform7", "Grass.png", new Transform(3700, 650, 500, 500));
      gO.tags.add("ground");
      gO.collider.boxCollider.transform.position.y = gO.transform.position.y * 0.002;
      gO.collider.boxCollider.transform.scale.y = 0.9;
      cat.Add(gO);

      gO = new GameObject("platform8", "Grass.png", new Transform(4200, 650, 500, 500));
      gO.tags.add("ground");
      gO.collider.boxCollider.transform.position.y = gO.transform.position.y * 0.002;
      gO.collider.boxCollider.transform.scale.y = 0.9;
      cat.Add(gO);*/

      gO = new GameObject("platform9", "Grass.png", new Transform(4700, 650, 500, 500));
      gO.tags.add("ground");
      gO.collider.boxCollider.transform.position.y = gO.transform.position.y * 0.002;
      gO.collider.boxCollider.transform.scale.y = 0.9;
      cat.Add(gO);


    //Logs
    gO = new GameObject("log0S", "logSide.png", new Transform(400, 375, 100, 100));
    gO.tags.add("ground");
    cat.Add(gO);
    part0GameObjects.add(gO);
    gO = new GameObject("log0S", "logSide.png", new Transform(700, 375, 100, 100));
    gO.tags.add("ground");
    cat.Add(gO);
    part0GameObjects.add(gO);
    gO = new GameObject("log0S", "logSide.png", new Transform(1100, 375, 100, 100));
    gO.tags.add("ground");
    cat.Add(gO);
    part0GameObjects.add(gO);
    gO = new GameObject("log0S", "logSide.png", new Transform(1500, 375, 100, 100));
    gO.tags.add("ground");
    cat.Add(gO);
    part0GameObjects.add(gO);

    //Tree
    gO = new GameObject("treeS", "ChistmasTree.png", new Transform(2500, 300, 300, 480));
    cat.Add(gO);

    //Platforms in Air
    gO = new GameObject("flyingPlatform0S", "platform.png", new Transform(3400, 450, 200, 100));
    gO.collider.boxCollider.transform.position.y = gO.transform.position.y * 0.06;
    gO.collider.boxCollider.transform.scale.y = 0.8;
    gO.tags.add("ground");
    cat.Add(gO);
    part1GameObjects.add(gO);

    gO = new GameObject("flyingPlatform0S", "platform.png", new Transform(3900, 350, 200, 100));
    gO.collider.boxCollider.transform.position.y = gO.transform.position.y * 0.06;
    gO.collider.boxCollider.transform.scale.y = 0.8;
    gO.tags.add("ground");
    cat.Add(gO);
    part1GameObjects.add(gO);

    gO = new GameObject("flyingPlatform0S", "platform.png", new Transform(4200, 450, 200, 100));
    gO.collider.boxCollider.transform.position.y = gO.transform.position.y * 0.06;
    gO.collider.boxCollider.transform.scale.y = 0.8;
    gO.tags.add("ground");
    cat.Add(gO);
    part1GameObjects.add(gO);

    gO = new GameObject("deathTrigger0", "Water.png", new Transform(3860, 850, 1180, 100));
    gO.collider.setIsTrigger(true);
    cat.Add(gO);
    part1GameObjects.add(gO);

    for (GameObject gameObject : gameObjects){
      gameObject.rb.gravityScale = 0;
      gameObject.rb.isKinematic = true;
      gameObject.collider.leftEdgeCollision = false;
      gameObject.collider.rightEdgeCollision = false;
      gameObject.collider.topEdgeCollision = false;
      gameObject.collider.bottomEdgeCollision = false;
    }
    
    // Einstellungen für den Performance-Test
int cols = 20;
int rows = 5;
int width = 40;   // Skaliert von vorher 100 auf 40
int height = 64;  // Skaliert von vorher 160 auf 64

int startX = 150;
int startY = 50;
int spacingX = 45;
int spacingY = 70;

for (int r = 0; r < rows; r++) {
    for (int c = 0; c < cols; c++) {
        float x = startX + (c * spacingX);
        float y = startY + (r * spacingY);
        
        GameObject go = new GameObject("testObj", "logLong.png", new Transform(x, y, width, height));
        go.rb.isKinematic = false;
        go.rb.gravityScale = 1;
    }
}

    //Create Player
    gO = new GameObject("player", "TopPlayer.png", new Transform(50, 450, 50, 40));
    gO.rb.gravityScale = 0;
    gO.collider.rightEdgeCollision = false;
    gO.AddComponent("Player");
    gO.tags.add("player");

  }



}

void UpdateScene() {
    //println("X: " + ground.transform.position.x);
    //println("Y: " + ground.transform.position.y);

    background(#4FB6F5);                  //Clear out all shapes
    updateGameObjects();                  //Update Physics and Components

    //UpdateEngine();

}

void setup() {
  size(1600, 900);
  frameRate(30);
  //screenSize = new Vector2(1100, 800);
  screenSize = new Vector2(1600, 900);
  //surface.setLocation(displayWidth/2 - width/2, displayHeight/2 - height/2);
  noSmooth();
  rectMode(CENTER);
  shapeMode(CENTER);
  imageMode(CENTER);
  textAlign(CENTER, CENTER);
  background(backgroundColor);
  //frameRate(1000);
  new Wait(1, "Timer");

  InitEngine();
  
  if(mode == MODE_PLAY){
    loadGameObjects();                    //Start Physics and Components
  }
}

void draw() {
  //println(""+time);
  if(mode == MODE_PLAY){
    UpdateScene();
  }else if(mode == MODE_ENGINE){
    UpdateEngine();

    //Inspector Inputfield Updating (Sending + Graphics);
  for(Inputfield iF : engineInputfields){
    if (iF.sended) {
        switch(iF.purpose){
          case "engine_name":
            selectedGameObject.name = iF.value;
            inspectorChanged = true;
            LoadHirachy();
            break;
          case "engine_tags":
            selectedGameObject.tags.add(iF.value);
            inspectorChanged = true;
            LoadHirachy();
            break;
          case "engine_posX":
            selectedGameObject.transform.position.x = int(iF.value) -movedDistance.x;
            inspectorChanged = true;
            break;
          case "engine_posY":
            selectedGameObject.transform.position.y = int(iF.value) -movedDistance.y;
            inspectorChanged = true;
            break;
          case "engine_scaX":
            selectedGameObject.transform.scale.x = int(iF.value);
            inspectorChanged = true;
            break;
          case "engine_scaY":
            selectedGameObject.transform.scale.y = int(iF.value);
            inspectorChanged = true;
            break;
          case "engine_gravscale":
            selectedGameObject.rb.gravityScale = int(iF.value);
            inspectorChanged = true;
            break;
          case "engine_velX":
            selectedGameObject.rb.velocity.x = int(iF.value);
            inspectorChanged = true;
            break;
          case "engine_velY":
            selectedGameObject.rb.velocity.y = int(iF.value);
            inspectorChanged = true;
            break;
          case "engine_collPosX":
            selectedGameObject.collider.transform.position.x = int(iF.value);
            inspectorChanged = true;
            break;
          case "engine_collPosY":
            selectedGameObject.collider.transform.position.y = int(iF.value);
            inspectorChanged = true;
            break;
          case "engine_collScaX":
            selectedGameObject.collider.transform.scale.x = int(iF.value);
            inspectorChanged = true;
            break;
          case "engine_collScaY":
            selectedGameObject.collider.transform.scale.y = int(iF.value);
            inspectorChanged = true;
            break;
          case "engine_rendShape":
            selectedGameObject.shapeType = iF.value;
            inspectorChanged = true;
            break;
        }
        iF.sended = false;
    }
    iF.Update();
    switch(iF.purpose){
          case "engine_posX":
            if(!iF.selected){
              iF.value = String.format("%.2f", selectedGameObject.transform.position.x -movedDistance.x);
            }
            break;
          case "engine_posY":
            if(!iF.selected){
              iF.value = String.format("%.2f", selectedGameObject.transform.position.y -movedDistance.y);
            }
            break;
          case "engine_scaX":
            if(!iF.selected){
              iF.value = String.format("%.2f", selectedGameObject.transform.scale.x);
            }
            break;
          case "engine_scaY":
            if(!iF.selected){
              iF.value = String.format("%.2f", selectedGameObject.transform.scale.y);
            }
            break;
          case "engine_gravscale":
            if(!iF.selected){
              iF.value = String.format("%.2f", selectedGameObject.rb.gravityScale);
            }
            break;
          case "engine_velX":
            if(!iF.selected){
              iF.value = String.format("%.2f", selectedGameObject.rb.velocity.x);
            }
            break;
          case "engine_velY":
            if(!iF.selected){
              iF.value = String.format("%.2f", selectedGameObject.rb.velocity.y);
            }
            break;
          case "engine_collPosX":
            if(!iF.selected){
              if(selectedGameObject.collider.type == "box"){
                iF.value = String.format("%.2f", selectedGameObject.collider.boxCollider.transform.position.x);
              }
            }
            break;
          case "engine_collPosY":
            if(!iF.selected){
              if(selectedGameObject.collider.type == "box"){
                iF.value = String.format("%.2f", selectedGameObject.collider.boxCollider.transform.position.y);
              }
            }
            break;
          case "engine_collScaX":
            if(!iF.selected){
              if(selectedGameObject.collider.type == "box"){
                iF.value = String.format("%.2f", selectedGameObject.collider.boxCollider.transform.scale.x);
              }
            }
            break;
          case "engine_collScaY":
            if(!iF.selected){
              if(selectedGameObject.collider.type == "box"){
                iF.value = String.format("%.2f", selectedGameObject.collider.boxCollider.transform.scale.y);
              }
            }
            break;
          case "engine_rendShape":
            if(!iF.selected){
              iF.value = selectedGameObject.shapeType;
            }
            break;
        }
    }
    if(inspectorChanged){
      inspectorChanged = false;
      engineTexts.clear();
      engineInputfields.clear();
      engineButtons.clear();
      engineCheckboxes.clear();
      LoadInspector();
    }


  }

  //println("X: " +mouseX+ " Y: " +mouseY);
  //WaitEvents();
  //println("movedDistance X: " + movedDistance.x + " Y: " + movedDistance.y);
}

void keyPressed() {
  if(mode == MODE_PLAY){
    //KeyPress for Components and input
    for (int i = 0; i < gameObjects.size(); i++) {        //foreach gameObject
      gameObjects.get(i).KeyPress("" + key);              //Send KeyPressed to Component
    }
    input.KeyPress();

    //Pause/Exit
    if(key == ESC){
    key = 0;
    println("Pause");
    }
  }

  //Deactivating Processing Shutdown
  if(key == ESC){
    key = 0;
  }

  //CTRL + Keys
  //println("Key: " + int(key) + "    KeyCode: " + keyCode);
  //Undo
  if (key == 26 && keyCode == 90) {
    println("undo");
  }

  //Redo
  if (key == 25 && keyCode == 89) {
    println("redo");
  }

  //Save
  if (key == 19 && keyCode == 83) {
    println("Saving...");
    SaveScene();
    println("Complete ✔");
  }

  //Exit to Engine
  if(key == 17 && keyCode == 81){
    mode = MODE_ENGINE;
    InitEngine();
  }


  //Inputfield Keyboard handeling

  if(mode == MODE_ENGINE){
    for(Inputfield iF : engineInputfields){
      if (keyCode == BACKSPACE) {
        iF.KeyPress("§**BACKSPACE**§");
      } else if (keyCode == DELETE) {
        iF.KeyPress("§**DELETE**§");
      } else if (keyCode == ENTER || keyCode == RETURN) {
        iF.KeyPress("§**ENTER**§");
      } else if (key != CODED) {
        iF.KeyPress(key +"");
      }
    }

    for(Inputfield i : hirachy.inputfields){
      if (keyCode == BACKSPACE) {
        i.KeyPress("§**BACKSPACE**§");
      } else if (keyCode == DELETE) {
        i.KeyPress("§**DELETE**§");
      } else if (keyCode == ENTER || keyCode == RETURN) {
        i.KeyPress("§**ENTER**§");
      } else if (key != CODED) {
        i.KeyPress(key +"");
      }
    }

    for(Inputfield IF : toolbar.inputfields){
      if (keyCode == BACKSPACE) {
        IF.KeyPress("§**BACKSPACE**§");
      } else if (keyCode == DELETE) {
        IF.KeyPress("§**DELETE**§");
      } else if (keyCode == ENTER || keyCode == RETURN) {
        IF.KeyPress("§**ENTER**§");
      } else if (key != CODED) {
        IF.KeyPress(key +"");
      }
    }
  }
  

  
}

void keyReleased() {
  if(mode == MODE_PLAY){
    input.KeyRelease();
  }
}

void mouseDragged() {
  if(mouseButton == RIGHT && mode == MODE_ENGINE && inside(new Transform(mouseX, mouseY, 0, 0), preview)){
    for(GameObject gO : gameObjects){
      gO.transform.position.x -= pmouseX - mouseX;
      gO.transform.position.y -= pmouseY - mouseY;
      movedDistance.x += pmouseX - mouseX;
      movedDistance.y += pmouseY - mouseY;
      //camera.position.x -= pmouseX - mouseX;
      //camera.position.y -= pmouseY - mouseY;
    }
  }
}

void mouseWheel(MouseEvent event){
  if(preview.position.x - preview.scale.x/2 < mouseX &&
  preview.position.x + preview.scale.x/2 > mouseX &&
  preview.position.y - preview.scale.y/2 < mouseY &&
  preview.position.y + preview.scale.y/2 < mouseY){
    if(event.getCount() > 0){
      previewScale.x *= 1.1;
      previewScale.y *= 1.1;
    }
  }
  if(hirachy.transform.position.x - hirachy.transform.scale.x/2 < mouseX &&
  hirachy.transform.position.x + hirachy.transform.scale.x/2 > mouseX &&
  hirachy.transform.position.y - hirachy.transform.scale.y/2 < mouseY &&
  hirachy.transform.position.y + hirachy.transform.scale.y/2 < mouseY){
    if(event.getCount() > 0){
      for(Button b: hirachy.buttons){
        b.transform.position.y -= 10;
      }
      
    }
  }
}

void mousePressed() {
  input.MousePress();
}

void mouseReleased() {
  input.MouseRelease();
}

void loadGameObjects() {
  gameController.Awake();
  gameController.Start();
  for (int i = 0; i < gameObjects.size(); i++) {        //foreach gameObject
    gameObjects.get(i).Start();                      //StartComponents
    gameObjects.get(i).rb.Physic();                  //Start Physics
  }
}

void updateGameObjects() {
  gameController.Update();
  for (int i = 0; i < gameObjects.size(); i++) {        //foreach gameObject
    gameObjects.get(i).Update();                      //Update Components
    gameObjects.get(i).rb.Physic();                  //Update Physics
  }

}


public GameObject Find(String name){
  for(GameObject gO : gameObjects){
    if(gO.name.equals(name)){
      return gO;
    }
  }
  println("The GameObject " + name + " does not exist");
  return null;
}

public Category FindCat(String name){
  for(Category category : categorys){
    if(category.name.equals(name)){
      return category;
    }
  }
  println("The Category " + name + " does not exist");
  return null;
}

void LoadHirachy(){
  hirachy.buttons.clear();
  hirachy.addButton("add", loadShape("AddButton.svg"), 20, 20, 40, 40);
  hirachy.addButton("remove", loadShape("RemoveButton.svg"), 70, 20, 40, 40);
  hirachy.addButton("addCategory", loadShape("AddButton.svg"), 20, 60, 30, 30);
  hirachy.inputfields.add(new Inputfield(95, 62, 100, 20));
  hirachy.addButton("removeCategory", loadShape("RemoveButton.svg"), 170, 60, 30, 30);
  ArrayList<GameObject> gOtoLoad = new ArrayList<GameObject>();
  for(GameObject gO : gameObjects){
    gOtoLoad.add(gO);
  }
  int n = 0;
  //Loading Categorys
  for(Category category : categorys){
    Button b = new Button(hirachy.transform.position.x, hirachy.transform.position.y - (hirachy.transform.position.y/2 -3) -100 + n*20, 
      hirachy.transform.scale.x -2, 18f, color(5), 
      new Text(color(0, 250, 250), 18, category.name, new Transform(), new Vector2(-1, 0)));
    b.name = category.name;
    b.text.transform.position.x -= 300;
    hirachy.buttons.add(b);
    n++;
    for(GameObject gO : category.content){
      b = new Button(hirachy.transform.position.x, hirachy.transform.position.y - (hirachy.transform.position.y/2 -3) -100 + n*20, 
        hirachy.transform.scale.x -2, 18f, color(5), 
        new Text(color(250), 18, gO.name, new Transform(), new Vector2(-1, 0)));
      b.text.transform.position.x -= 250;
      b.name = gO.name;
      hirachy.buttons.add(b);
      gOtoLoad.remove(gO);
      n++;
    }
  }

  //Loading Rest gOs
  for(GameObject gO : gOtoLoad){
    Button b = new Button(hirachy.transform.position.x, hirachy.transform.position.y - (hirachy.transform.position.y/2 -3) -100 + n*20, 
      hirachy.transform.scale.x -2, 18f, color(5), 
      new Text(color(250), 18, gO.name, new Transform(), new Vector2(-1, 0)));
    b.text.transform.position.x -= 300;
    b.name = gO.name;
    hirachy.buttons.add(b);
    n++;
  }
}

void LoadInspector(){
  //Loading stats for selected GameObject
  int yPos = 1;
  //Title
  Inputfield iF = new Inputfield(inspector.transform.position.x - inspector.transform.scale.x/2.3 +80, inspector.transform.position.y - inspector.transform.scale.y/2.3, 170, 30);
  iF.purpose = "engine_name";
  iF.value = selectedGameObject.name;
  iF.requireEnter = false;
  iF.replaceValue = false;
  iF.keepValue = true;
  engineInputfields.add(iF);
  textAlign(LEFT, CENTER);
  //engineTexts.add(new Text(color(255), 30, selectedGameObject.name, inspector.transform.position.x - inspector.transform.scale.x/2.3, inspector.transform.position.y - inspector.transform.scale.y/2.2, 10, 10));
  //Tags
  iF = new Inputfield(inspector.transform.position.x - inspector.transform.scale.x/2.3 +220, inspector.transform.position.y - inspector.transform.scale.y/2.3, 95, 20);
  iF.purpose = "engine_tags";
  iF.value = "";
  iF.requireEnter = true;
  iF.replaceValue = false;
  iF.keepValue = true;
  engineInputfields.add(iF);

  Button b = new Button(loadShape("RemoveButton.svg"), inspector.transform.position.x - inspector.transform.scale.x/2.3 +285, inspector.transform.position.y - inspector.transform.scale.y/2.3, 20, 20);
  b.purpose = "removeTag";
  engineButtons.add(b);

  int tagYPos = 20;
  for(String tag : selectedGameObject.tags){
    engineTexts.add(new Text(color(255), 20, tag, new Transform(inspector.transform.position.x - inspector.transform.scale.x/2.3 +170, inspector.transform.position.y - inspector.transform.scale.y/2.3 +tagYPos, 40, 10)));
    tagYPos += 20;
  }

  //Transform
  engineTexts.add(new Text(color(255), 20, "Transfom", inspector.transform.position.x - inspector.transform.scale.x/2.3, inspector.transform.position.y - inspector.transform.scale.y/2.5, 10, 10));
  
  //Pos
  engineTexts.add(new Text(color(255), 20, "Position", inspector.transform.position.x - inspector.transform.scale.x/2.3, inspector.transform.position.y - inspector.transform.scale.y/2.5 +20, 10, 10));
  textAlign(CENTER, CENTER);
  iF = new Inputfield(inspector.transform.position.x - inspector.transform.scale.x/2.8, inspector.transform.position.y - inspector.transform.scale.y/2.6 +30, 60, 20);
  iF.purpose = "engine_posX";
  iF.value = String.format("%.2f", selectedGameObject.transform.position.x +movedDistance.x);
  iF.requireEnter = false;
  iF.onlyNumbers = true;
  iF.replaceValue = false;
  iF.keepValue = true;
  engineInputfields.add(iF);

  iF = new Inputfield(inspector.transform.position.x - inspector.transform.scale.x/2.8 +90, inspector.transform.position.y - inspector.transform.scale.y/2.6 +30, 60, 20);
  iF.purpose = "engine_posY";
  iF.value = String.format("%.2f", selectedGameObject.transform.position.y +movedDistance.y);
  iF.requireEnter = false;
  iF.onlyNumbers = true;
  iF.replaceValue = false;
  iF.keepValue = true;
  engineInputfields.add(iF);

  //Sca
  textAlign(LEFT, CENTER);
  engineTexts.add(new Text(color(255), 20, "Scale", inspector.transform.position.x - inspector.transform.scale.x/2.3, inspector.transform.position.y - inspector.transform.scale.y/2.8 +30, 10, 10));
  textAlign(CENTER, CENTER);
  iF = new Inputfield(inspector.transform.position.x - inspector.transform.scale.x/2.8, inspector.transform.position.y - inspector.transform.scale.y/2.8 +60, 60, 20);
  iF.purpose = "engine_scaX";
  iF.value = String.format("%.2f", selectedGameObject.transform.scale.x);
  iF.requireEnter = false;
  iF.onlyNumbers = true;
  iF.replaceValue = false;
  iF.keepValue = true;
  engineInputfields.add(iF);

  iF = new Inputfield(inspector.transform.position.x - inspector.transform.scale.x/2.8 +90, inspector.transform.position.y - inspector.transform.scale.y/2.8 +60, 60, 20);
  iF.purpose = "engine_scaY";
  iF.value = String.format("%.2f", selectedGameObject.transform.scale.y);
  iF.requireEnter = false;
  iF.onlyNumbers = true;
  iF.replaceValue = false;
  iF.keepValue = true;
  engineInputfields.add(iF);


  //Rigidbody
  textAlign(LEFT, CENTER);
  engineTexts.add(new Text(color(255), 20, "Rigidbody", inspector.transform.position.x - inspector.transform.scale.x/2.3, (inspector.transform.position.y - inspector.transform.scale.y/2.5) + 130, 10, 10));
  engineTexts.add(new Text(color(255), 20, "Velocity", inspector.transform.position.x - inspector.transform.scale.x/2.3, (inspector.transform.position.y - inspector.transform.scale.y/2.5) + 150, 10, 10));
  textAlign(CENTER, CENTER);
  iF = new Inputfield(inspector.transform.position.x - inspector.transform.scale.x/2.8, inspector.transform.position.y - inspector.transform.scale.y/3.8 +55, 60, 20);
  iF.purpose = "engine_velX";
  iF.value = String.format("%.2f", selectedGameObject.rb.velocity.x);
  iF.requireEnter = false;
  iF.onlyNumbers = true;
  iF.replaceValue = false;
  iF.keepValue = true;
  engineInputfields.add(iF);

  iF = new Inputfield(inspector.transform.position.x - inspector.transform.scale.x/2.8 +90, inspector.transform.position.y - inspector.transform.scale.y/3.8 +55, 60, 20);
  iF.purpose = "engine_velY";
  iF.value = String.format("%.2f", selectedGameObject.rb.velocity.y);
  iF.requireEnter = false;
  iF.onlyNumbers = true;
  iF.replaceValue = false;
  iF.keepValue = true;
  engineInputfields.add(iF);

  engineTexts.add(new Text(color(255), 20, "Gravity Scale", inspector.transform.position.x - inspector.transform.scale.x/2.3, (inspector.transform.position.y - inspector.transform.scale.y/4) + 65, 10, 10));
  iF = new Inputfield(inspector.transform.position.x - inspector.transform.scale.x/2.8, inspector.transform.position.y - inspector.transform.scale.y/4 +85, 60, 20);
  iF.purpose = "engine_gravscale";
  iF.value = String.format("%.2f", selectedGameObject.rb.velocity.y);
  iF.requireEnter = false;
  iF.onlyNumbers = true;
  iF.replaceValue = false;
  iF.keepValue = true;
  engineInputfields.add(iF);

  Checkbox cb = new Checkbox(new Transform(inspector.transform.position.x - inspector.transform.scale.x/2.8, inspector.transform.position.y - inspector.transform.scale.y/2.5 +250, 20, 20), new Text(color(255), 20, "isKinematic", new Transform()));
  cb.purpose = "engine_isKinematic";
  cb.value = selectedGameObject.rb.isKinematic;
  engineCheckboxes.add(cb);



  //Collider
  textAlign(LEFT, CENTER);
  switch(selectedGameObject.collider.type){
    case "box":
      engineTexts.add(new Text(color(255), 20, "Box Collider", inspector.transform.position.x - inspector.transform.scale.x/2.3, (inspector.transform.position.y - inspector.transform.scale.y/2.5) + 280, 10, 10));
      break;
    case "circle":
      engineTexts.add(new Text(color(255), 20, "Circle Collider", inspector.transform.position.x - inspector.transform.scale.x/2.3, (inspector.transform.position.y - inspector.transform.scale.y/2.5) + 280, 10, 10));
      break;
  }
  cb = new Checkbox(new Transform(inspector.transform.position.x - inspector.transform.scale.x/2.3 +200, (inspector.transform.position.y - inspector.transform.scale.y/2.5) + 280, 20, 20), new Text(color(255), 20, "", new Transform()));
  cb.purpose = "engine_collActive";
  cb.value = selectedGameObject.collider.active;
  engineCheckboxes.add(cb);

  engineTexts.add(new Text(color(255), 20, "Position", inspector.transform.position.x - inspector.transform.scale.x/2.3, inspector.transform.position.y - inspector.transform.scale.y/2.5 +300, 10, 10));
  textAlign(CENTER, CENTER);
  b = new Button(loadShape("ColliderIcon.svg"), inspector.transform.position.x - inspector.transform.scale.x/2.3 +100, inspector.transform.position.y - inspector.transform.scale.y/2.5 +300, 25, 25);
  b.purpose = "colliderBounds";
  engineButtons.add(b);
  iF = new Inputfield(inspector.transform.position.x - inspector.transform.scale.x/2.8, inspector.transform.position.y - inspector.transform.scale.y/3.8 +200, 60, 20);
  iF.purpose = "engine_collPosX";
  if(selectedGameObject.collider.type == "box"){
    iF.value = String.format("%.2f", selectedGameObject.collider.boxCollider.transform.position.x);
  }
  iF.requireEnter = false;
  iF.replaceValue = false;
  iF.keepValue = true;
  engineInputfields.add(iF);

  iF = new Inputfield(inspector.transform.position.x - inspector.transform.scale.x/2.8 +80, inspector.transform.position.y - inspector.transform.scale.y/3.8 +200, 60, 20);
  iF.purpose = "engine_collPosY";
  if(selectedGameObject.collider.type == "box"){
    iF.value = String.format("%.2f", selectedGameObject.collider.boxCollider.transform.position.y);
  }
  iF.requireEnter = false;
  iF.replaceValue = false;
  iF.keepValue = true;
  engineInputfields.add(iF);

  engineTexts.add(new Text(color(255), 20, "Scale", inspector.transform.position.x - inspector.transform.scale.x/2.3, inspector.transform.position.y - inspector.transform.scale.y/2.5 +345, 10, 10));
  iF = new Inputfield(inspector.transform.position.x - inspector.transform.scale.x/2.8, inspector.transform.position.y - inspector.transform.scale.y/3.8 +240, 60, 20);
  iF.purpose = "engine_collScaX";
  if(selectedGameObject.collider.type == "box"){
    iF.value = String.format("%.2f", selectedGameObject.collider.boxCollider.transform.scale.x);
  }
  iF.requireEnter = false;
  iF.replaceValue = false;
  iF.keepValue = true;
  engineInputfields.add(iF);

  iF = new Inputfield(inspector.transform.position.x - inspector.transform.scale.x/2.8 +80, inspector.transform.position.y - inspector.transform.scale.y/3.8 +240, 60, 20);
  iF.purpose = "engine_collScaY";
  if(selectedGameObject.collider.type == "box"){
    iF.value = String.format("%.2f", selectedGameObject.collider.boxCollider.transform.scale.y);
  }
  iF.requireEnter = false;
  iF.replaceValue = false;
  iF.keepValue = true;
  engineInputfields.add(iF);

  cb = new Checkbox(new Transform(inspector.transform.position.x - inspector.transform.scale.x/2.8 +150, inspector.transform.position.y - inspector.transform.scale.y/3.8 +220, 20, 20), new Text(color(255), 20, "isTrigger", new Transform()));
  cb.purpose = "engine_collIsTrigger";
  cb.value = selectedGameObject.collider.isTrigger;
  engineCheckboxes.add(cb);

  cb = new Checkbox(new Transform(inspector.transform.position.x - inspector.transform.scale.x/2.8, inspector.transform.position.y - inspector.transform.scale.y/3.8 +270, 20, 20), new Text(color(255), 20, "left Edgecollision", new Transform()));
  cb.purpose = "engine_leftEdgecollision";
  cb.value = selectedGameObject.collider.leftEdgeCollision;
  engineCheckboxes.add(cb);
  cb = new Checkbox(new Transform(inspector.transform.position.x - inspector.transform.scale.x/2.8, inspector.transform.position.y - inspector.transform.scale.y/3.8 +295, 20, 20), new Text(color(255), 20, "right Edgecollision", new Transform()));
  cb.purpose = "engine_rightEdgecollision";
  cb.value = selectedGameObject.collider.rightEdgeCollision;
  engineCheckboxes.add(cb);
  cb = new Checkbox(new Transform(inspector.transform.position.x - inspector.transform.scale.x/2.8, inspector.transform.position.y - inspector.transform.scale.y/3.8 +320, 20, 20), new Text(color(255), 20, "top Edgecollision", new Transform()));
  cb.purpose = "engine_topEdgecollision";
  cb.value = selectedGameObject.collider.topEdgeCollision;
  engineCheckboxes.add(cb);
  cb = new Checkbox(new Transform(inspector.transform.position.x - inspector.transform.scale.x/2.8, inspector.transform.position.y - inspector.transform.scale.y/3.8 +345, 20, 20), new Text(color(255), 20, "bottom Edgecollision", new Transform()));
  cb.purpose = "engine_bottomEdgecollision";
  cb.value = selectedGameObject.collider.bottomEdgeCollision;
  engineCheckboxes.add(cb);


  //Renderer
  engineTexts.add(new Text(color(255), 20, "Sprite Renderer", inspector.transform.position.x - inspector.transform.scale.x/2.3, (inspector.transform.position.y - inspector.transform.scale.y/2.5) + 490, 10, 10));
  engineTexts.add(new Text(color(255), 20, "Shape: ", inspector.transform.position.x - inspector.transform.scale.x/2.3, (inspector.transform.position.y - inspector.transform.scale.y/2.5) + 510, 10, 10));
  iF = new Inputfield(inspector.transform.position.x - inspector.transform.scale.x/2.8 +110, inspector.transform.position.y - inspector.transform.scale.y/2.5 +510, 150, 20);
  iF.purpose = "engine_rendShape";
  iF.value = selectedGameObject.shapeType;
  iF.requireEnter = false;
  iF.replaceValue = false;
  iF.keepValue = true;
  engineInputfields.add(iF);

  yPos= 540;
  //Other Components
  for(Component component : selectedGameObject.components){
    switch(component.type){
      case "Text":
        engineTexts.add(new Text(color(255), 20, "Text", inspector.transform.position.x - inspector.transform.scale.x/2.3, (inspector.transform.position.y - inspector.transform.scale.y/2.5) + yPos, 10, 10));
        b = new Button(loadShape("RemoveButton.svg"), inspector.transform.position.x +200, (inspector.transform.position.y - inspector.transform.scale.y/2.5) +yPos, 25, 25);
        b.purpose = "removeTextComponent";
        engineButtons.add(b);
        
        engineTexts.add(new Text(color(255), 20, "Content: ", inspector.transform.position.x - inspector.transform.scale.x/2.3, (inspector.transform.position.y - inspector.transform.scale.y/2.5) + yPos+23, 10, 10));
        iF = new Inputfield(inspector.transform.position.x - inspector.transform.scale.x/2.3, (inspector.transform.position.y - inspector.transform.scale.y/2.5) + yPos+45, 150, 20);
        iF.purpose = "engine_text";
        iF.value = ((Text)component).content;
        iF.requireEnter = false;
        iF.replaceValue = false;
        iF.keepValue = true;
        yPos+=50;
        break;
      case "Button":
        engineTexts.add(new Text(color(255), 20, "Button", inspector.transform.position.x - inspector.transform.scale.x/2.3, (inspector.transform.position.y - inspector.transform.scale.y/2.5) + yPos, 10, 10));
        b = new Button(loadShape("RemoveButton.svg"), inspector.transform.position.x +200, (inspector.transform.position.y - inspector.transform.scale.y/2.5) +yPos, 25, 25);
        b.purpose = "removeButtonComponent";
        engineButtons.add(b);
        
        yPos+=50;
        break;
      case "Player":
        engineTexts.add(new Text(color(255), 20, "Player", inspector.transform.position.x - inspector.transform.scale.x/2.3, (inspector.transform.position.y - inspector.transform.scale.y/2.5) + yPos, 10, 10));
        b = new Button(loadShape("RemoveButton.svg"), inspector.transform.position.x +200, (inspector.transform.position.y - inspector.transform.scale.y/2.5) +yPos, 25, 25);
        b.purpose = "removePlayerComponent";
        engineButtons.add(b);
        
        yPos+=50;
        break;
    }
  }

  b = new Button(loadShape("AddButton.svg"), inspector.transform.position.x, (inspector.transform.position.y - inspector.transform.scale.y/2.5) +yPos, 30, 30);
  b.purpose = "addComponent";
  engineButtons.add(b);
}

void SaveScene(){
  int i = 0;
  scene.setInt("gOCount", 0);
  for(GameObject gO : gameObjects){
    scene.setInt("gOCount", i+1);
    scene.setString(i +"", gO.name);
    scene.setFloat(gO.name + "_posX", gO.transform.position.x);
    scene.setFloat(gO.name + "_posY", gO.transform.position.y);
    scene.setFloat(gO.name + "_scaX", gO.transform.scale.x);
    scene.setFloat(gO.name + "_scaY", gO.transform.scale.y);
    scene.setString(gO.name + "_shapeType", gO.shapeType);
    scene.setString(gO.name + "_shape", gO.shapeName);
    scene.setFloat(gO.name + "_lifetime", gO.lifetime);
    scene.setFloat(gO.name + "_gravityScale", gO.rb.gravityScale);
    scene.setBoolean(gO.name + "_isKinematic", gO.rb.isKinematic);
    scene.setBoolean(gO.name + "_colliderLeftEdge", gO.collider.leftEdgeCollision);
    scene.setBoolean(gO.name + "_colliderRightEdge", gO.collider.rightEdgeCollision);
    scene.setBoolean(gO.name + "_colliderTopEdge", gO.collider.topEdgeCollision);
    scene.setBoolean(gO.name + "_colliderBottomEdge", gO.collider.bottomEdgeCollision);
    scene.setBoolean(gO.name + "_colliderActive", gO.collider.active);
    scene.setString(gO.name + "_colliderType", gO.collider.type);
    scene.setBoolean(gO.name + "_colliderTrigger", gO.collider.isTrigger);
    scene.setInt(gO.name + "_componentCount", gO.components.size());
    int n = 0;
    for(Component component : gO.components){
      scene.setString(gO.name + "_component" + n +"Type", component.type);
      switch(component.type){
        case "Text":
          break;
        case "Button":
          break;
        case "Player":
          
          break;  
      }
      n++;
    }
    i++;
  }
  i = 0;
  scene.setInt("catCount", 0);
  for(Category category : categorys){
    scene.setInt("catCount", i+1);
    scene.setString("cat_" +i, category.name);
    scene.setInt("cat_" + category.name + "_gOCount", category.content.size());
    int n = 0;
    for(GameObject gO : category.content){
      scene.setString("cat_" + category.name + "_gO" +n, gO.name);
      n++;
    }
    i++;
  }

  saveJSONObject(scene, "data/"+activeScene+".json");
}

void LoadScene(String name){
  //Load GameObjects
  gameObjects.clear();
  if (loadJSONObject("data/"+name+".json") != null) {
    scene = loadJSONObject("data/"+name+".json");
    for(int i = 0; i < scene.getInt("gOCount"); i++){
      String gOname = scene.getString(i+"");
      GameObject gO = new GameObject(gOname, scene.getString(gOname + "_shapeType"), new Transform(scene.getFloat(gOname + "_posX"), scene.getFloat(gOname + "_posY"), scene.getFloat(gOname + "_scaX"), scene.getFloat(gOname + "_scaY")));
      gO.lifetime = scene.getFloat(gOname + "_lifetime");
      gO.rb.gravityScale = scene.getFloat(gOname + "_gravityScale");
      gO.rb.isKinematic = scene.getBoolean(gOname + "_isKinematic");
      gO.collider.leftEdgeCollision = scene.getBoolean(gO.name + "_colliderLeftEdge");
      gO.collider.rightEdgeCollision = scene.getBoolean(gO.name + "_colliderRightEdge");
      gO.collider.topEdgeCollision = scene.getBoolean(gO.name + "_colliderTopEdge");
      gO.collider.bottomEdgeCollision = scene.getBoolean(gO.name + "_colliderBottomEdge");
      gO.collider.active = scene.getBoolean(gOname + "_colliderActive");
      gO.collider.isTrigger = scene.getBoolean(gOname + "_colliderTrigger");
      for(int n = 0; n < scene.getInt(gOname + "_componentCount"); n++){
        gO.AddComponent(scene.getString(gOname + "_component" + n +"Type"));
      }
    }
    //Load Categorys
    categorys.clear();
    for(int i = 0; i < scene.getInt("catCount"); i++){
      String catname = scene.getString("cat_"+i);
      ArrayList<GameObject>  content = new ArrayList<GameObject>();
      for(int n = 0; n < scene.getInt("cat_" + catname + "_gOCount"); n++){
        content.add(Find(scene.getString("cat_" + catname + "_gO" +n)));
      }
      new Category(catname, content);
    }
  }else {
    println("The Scene "+name+" does not exist, creating new Scene...");
    scene = new JSONObject();
    saveJSONObject(scene, "data/"+name+".json");
  }
  activeScene = name;
}

void WaitEvents(){
  for (Wait wait : waitJobs){
    if(millis() >= wait.startTime + wait.waitTime *1000 && wait.id != "TypingText"){
      waitJobs.remove(wait);
      switch(wait.id){
        case "Timer":
          Timer();
          return;
        case "InputCooldown":
          InputCooldown(wait.string);
          return;
      }
      for(GameObject gO : gameObjects){
        for(Component component : gO.components){
          if(component.type == "Text"){
            if(((Text)component).typeEffect){
              if (wait.id.equals("TypingText")) {
                text(((Text)component).content.charAt(((Text)component).character)+"", ((Text)component).transform.position.x, ((Text)component).transform.position.y);
                ((Text)component).character++;
                new Wait(0.3, "TypingText");
              }
            }
          }
        }
      }
    }
  }
}

void Timer(){
  new Wait(1, "Timer");
  time++;
}

void InputCooldown(String arg){
  if(input.equals("Click")){

  }else if(input.actions.contains(arg)){

  }
}

//Utility Method for checking if obj0 is inside obj1
boolean inside(Transform obj0, Transform obj1){
  if (obj1.position.x + obj1.scale.x/2 > obj0.position.x - obj0.scale.x/2 &&
      obj1.position.x - obj1.scale.x/2 < (obj0.position.x - obj0.scale.x/2) + obj0.scale.x &&
      obj1.position.y + obj1.scale.y/2 > obj0.position.y - obj0.scale.y/2 &&
      obj1.position.y - obj1.scale.y/2 < (obj0.position.y - obj0.scale.y/2) + obj0.scale.y) {
    return true;
  } else {
    return false                             ;
  }
}
