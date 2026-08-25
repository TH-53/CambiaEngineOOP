public class GameController {
  public final int TOP = 0;
  public final int SIDE = 1;

  Vector2 genPos = new Vector2(0, 0);
  Vector2 tilePos = new Vector2(0, 0);
  Vector2 startPos = new Vector2(50, 450);
  GameObject player = Find("player");
  public int state = TOP;
  boolean inside = false;
  public int screenIndex = 0;

  JSONObject save = new JSONObject();

  public void Awake() {
  }

  public void Start() {
    //SetUp
    player = Find("player");
    genPos = player.transform.position;   //Tempvar for Tile-Move
    tilePos = new Vector2(800, 450);

    FindCat("Side").active(false);
    //LAGFIX
    for(GameObject gameObject : part1GameObjects){
      gameObject.active = false;
    }
  }

  public void Update() {

    //Moving/Updating Tiles/Map
    if(!inside){
      if (state == TOP) {
        if(screenIndex < 1){
          image(loadImage("GrassBunch.png"), tilePos.x, tilePos.y, 1600, 900);  
        }
        image(loadImage("GrassBunch.png"), tilePos.x + 1600, tilePos.y, 1600, 900);
        if(screenIndex == 2){
          image(loadImage("GrassBunch.png"), tilePos.x + 3200, tilePos.y, 1600, 900);

          image(loadImage("Water.png"), tilePos.x + 2750, 250, 500, 500);
          image(loadImage("Water.png"), tilePos.x + 2750, 750, 500, 500);
          image(loadImage("Water.png"), tilePos.x + 2750, 1250, 500, 500);
          image(loadImage("Water.png"), tilePos.x + 3250, 250, 500, 500);
          image(loadImage("Water.png"), tilePos.x + 3250, 750, 500, 500);
          image(loadImage("Water.png"), tilePos.x + 3250, 1250, 500, 500);
        }
      }
    }


    //Changing Perspective
    if (keyPressed) {
      if (input.Action) {
        input.Action = false;
        if (state == TOP) {
          state = SIDE;
          FindCat("Top").active(false);
          FindCat("Side").active(true);
          //LAGFIX
          if(screenIndex != 0){
            for(GameObject gameObject : part0GameObjects){
              gameObject.active = false;
            }
          }
          if(screenIndex != 2){
            for(GameObject gameObject : part1GameObjects){
              gameObject.active = false;
            }
          }
          player.rb.gravityScale = 1;
          player.transform.position.y = 350;
          player.transform.scale.y = 80;
          player.shapeType = "SidePlayer.png";

        } else {
          state = TOP;
          FindCat("Side").active(false);
          FindCat("Top").active(true);
          //LAGFIX
          if(screenIndex != 0){
            for(GameObject gameObject : part0GameObjects){
              gameObject.active = false;
            }
          }
          if(screenIndex != 2){
            for(GameObject gameObject : part1GameObjects){
              gameObject.active = false;
            }
          }
          player.rb.gravityScale = 0;
          genPos = player.transform.position;
          player.transform.scale.y = 40;
          player.shapeType = "TopPlayer.png";
        }
      }

      //Manual Respawn
      if(keyCode == ENTER || keyCode == RETURN){
        player.transform.position = startPos;
      }

    }

    //Screen Based Camera
    //LagFix:
    //going up: deactivate start     going up and is end(2): activate end
    //going down: deactivate end            going down and is start(0): activate start
  
    if(player.collider.boxCollider.corner.x > width){
      screenIndex++;
      if (screenIndex == 0){
        player.collider.leftEdgeCollision = true;
      }else{
        player.collider.leftEdgeCollision = false;
      }
      if (screenIndex == 2){
        player.collider.rightEdgeCollision = true;
        //LAGFIX
        for(GameObject gameObject : part1GameObjects){
          gameObject.active = true;
        }
        switch(state){
        case 1:
          for(GameObject gameObject : FindCat("Top").content){
            gameObject.active = false;
          }
          break;
        case 0:
          for(GameObject gameObject : FindCat("Side").content){
            gameObject.active = false;
          }
          break;
        }
      }else{
        player.collider.rightEdgeCollision = false;
      }
      if(screenIndex > 2 || screenIndex < 0 ){
        return;
      }
      //player.transform.position.x -= 300;
      for(GameObject gO : gameObjects){
        gO.transform.position.x -= 1600;
      }
      tilePos.x -= 1600;
      //LAGFIX
      for(GameObject gameObject : part0GameObjects){
        gameObject.active = false;
      }
    }

    if(player.collider.boxCollider.corner.x + player.transform.scale.x < 0){
      screenIndex--;
      if (screenIndex == 0){
        player.collider.leftEdgeCollision = true;
        //LAGFIX
        for(GameObject gameObject : part0GameObjects){
          gameObject.active = true;
        }
        switch(state){
        case 1:
          for(GameObject gameObject : FindCat("Top").content){
            gameObject.active = false;
          }
          break;
        case 0:
          for(GameObject gameObject : FindCat("Side").content){
            gameObject.active = false;
          }
          break;
        }
      }else{
        player.collider.leftEdgeCollision = false;
      }
      if (screenIndex == 2){
        player.collider.rightEdgeCollision = true;
      }else{
        player.collider.rightEdgeCollision = false;
      }
      if(screenIndex > 2 || screenIndex < 0 ){
        return;
      }
      //player.transform.position.x += 800;
      for(GameObject gO : gameObjects){
        gO.transform.position.x += 1600;
      }
      tilePos.x += 1600;
      //LAGFIX
      for(GameObject gameObject : part1GameObjects){
        gameObject.active = false;
      }
    }

    //DeathTrigger
    if(state == SIDE){
      if(Find("deathTrigger0").collider.boxCollider.collisionEnter(player)){
        player.transform.position = startPos;
      }
    }

  }
}
