public class CircleCollider2D extends Collider{

  private Transform transform = new Transform();
  private boolean collisionEntered = false;
  private GameObject relatedGameObject;

  public boolean isTrigger = false;
  public boolean active = true;
  public Vector2 corner = new Vector2(0, 0);  
  private float radius = transform.scale.x * 0.5;
  
  public Vector2 collisionOrigin = new Vector2(0, 0);
  public boolean leftEdgeCollision = true;
  public boolean rightEdgeCollision = true;
  public boolean topEdgeCollision = true;
  public boolean bottomEdgeCollision = true;
  private boolean leftCollision = false;
  private boolean rightCollision = false;
  private boolean upCollision = false;
  private boolean downCollision = false;
  public boolean snapBack = true;

  public float friction = 0;
  public float bouncyness = 0;

  public CircleCollider2D(GameObject relatedGameObject) {
    this.relatedGameObject = relatedGameObject;
    //println(relatedGameObject.transform.position.x);
    corner = new Vector2(relatedGameObject.transform.position.x - relatedGameObject.transform.scale.x * 0.5,
    relatedGameObject.transform.position.y - relatedGameObject.transform.scale.y * 0.5);
    transform = relatedGameObject.transform;
    radius = transform.scale.x * 0.5;
  }

  public boolean collisionEnter(GameObject other) {
    boolean result = false;
    if(other.collider.type == "circle"){
      if (dist(other.transform.position.x, other.transform.position.y, transform.position.x, transform.position.y) < radius) {
        println("collide");
        result = true;

      } else {
        result = false;
      }
    }else if(other.collider.type == "box"){
      if(relatedGameObject.rb.velocity.x > 0){
        if (dist(other.transform.position.x, transform.position.y, transform.position.x, transform.position.y) < radius) {
          println("CC, LS, box");
          //result = true;

        }
      } else if(relatedGameObject.rb.velocity.x < 0){
        if (dist(other.transform.position.x, other.transform.position.y, transform.position.x, transform.position.y) < radius) {
          println("CC, AS, box");
          //result = true;

        }
      }

    }
    
    /*if (other.position.y <= transform.position.y &&
     other.position.y >= transform.position.y + transform.scale.y) {
     result = true;
     }*/
    return result;
  }

  public boolean collisionEnter(Transform other) {
    if (dist(other.position.x, other.position.y, transform.position.x, transform.position.y) < radius) {
      return true;
    } else {
      return false;
    }
  }

  public boolean collisionExit(GameObject other) {
    boolean result = false;
    if (collisionEntered) {
      for (int i = 0; i<transform.position.x; i++) {
        if (other.transform.position.x != transform.position.x + i) {
          result = true;
          collisionEntered = false;
        }
      }
      for (int i = 0; i<transform.position.y; i++) {
        if (other.transform.position.y != transform.position.y + i) {
          result = true;
          collisionEntered = false;
        }
      }
    }
    return result;
  }
  
  public boolean collisionExit() {
    boolean result = false;
    if (collisionEntered && !leftCollision && !rightCollision && !upCollision && !downCollision/* &&
      !leftEdgeCollision && !rightEdgeCollision && !upEdgeCollision && !downEdgeCollision*/) {
      result = true;
    }
    return result;
  }

  void ObjectCollision(){
    transform.position = new Vector2(relatedGameObject.transform.position.x + relatedGameObject.transform.scale.x * 0.5,
    relatedGameObject.transform.position.y + relatedGameObject.transform.scale.y * 0.5);
    /*fill(255, 0, 0);
    rect(transform.position.x, transform.position.y, 50, 50);
    fill(255, 255, 0);
    rect(relatedGameObject.transform.position.x, relatedGameObject.transform.position.y, 5, 5);*/
    //println("ball");
    //println(object.collider.bouncyness);
    for (int i = 0; i < gameObjects.size(); i++) {

      //rect(GameController.gameObjects.get(i).transform.position.x, GameController.gameObjects.get(i).transform.position.y, GameController.gameObjects.get(i).transform.scale.x, GameController.gameObjects.get(i).transform.scale.y);

      if (collisionEnter(gameObjects.get(i)) && gameObjects.get(i).collider.active) {
        if (!relatedGameObject.collider.isTrigger && !gameObjects.get(i).collider.isTrigger) {
          //Collision
          //relatedGameObject.rb.velocity.x -= relatedGameObject.rb.velocity.x;
          //relatedGameObject.rb.velocity.y -= relatedGameObject.rb.velocity.y;

          if (collisionOrigin.x == -1 || collisionOrigin.x == 1) {

            //GameController.gameObjects.get(i).rb.velocity.x -= GameController.gameObjects.get(i).rb.velocity.x;
            if (!gameObjects.get(i).rb.isKinematic && !relatedGameObject.rb.isKinematic && bouncyness == 0 && bouncyness == 0) {
              println("0");
              gameObjects.get(i).rb.velocity.x = gameObjects.get(i).rb.velocity.x -
              gameObjects.get(i).rb.velocity.x + relatedGameObject.rb.velocity.x;
              relatedGameObject.rb.velocity.x = relatedGameObject.rb.velocity.x -
              relatedGameObject.rb.velocity.x + gameObjects.get(i).rb.velocity.x;
              
            }
            else if(!relatedGameObject.rb.isKinematic && bouncyness == 0){
              relatedGameObject.rb.velocity.x = relatedGameObject.rb.velocity.x -
              relatedGameObject.rb.velocity.x;
            }
            else if(!gameObjects.get(i).rb.isKinematic && bouncyness == 0){
              /*GameController.gameObjects.get(i).rb.velocity.x = GameController.gameObjects.get(i).rb.velocity.x -
              GameController.gameObjects.get(i).rb.velocity.x;*/
            }
            

            if(bouncyness > 0){
              relatedGameObject.rb.velocity.x *= bouncyness * -1;
            }
            
            //GameController.gameObjects.get(i).rb.velocity.x *= -1;
            //GameController.gameObjects.get(i).rb.velocity.x *= bouncyness * -1;
            //GameController.gameObjects.get(i).rb.velocity.x = 0;
          }
          if (collisionOrigin.y == -1 || collisionOrigin.y == 1) {
            //GameController.gameObjects.get(i).rb.velocity.y -= GameController.gameObjects.get(i).rb.velocity.y;

            if (!relatedGameObject.rb.isKinematic && !gameObjects.get(i).rb.isKinematic && bouncyness == 0) {
              println("0");
              gameObjects.get(i).rb.velocity.y = gameObjects.get(i).rb.velocity.y -
              gameObjects.get(i).rb.velocity.y + relatedGameObject.rb.velocity.y;
              relatedGameObject.rb.velocity.y = relatedGameObject.rb.velocity.y -
              relatedGameObject.rb.velocity.y + gameObjects.get(i).rb.velocity.y;
              
            }
            else if(!relatedGameObject.rb.isKinematic && bouncyness == 0){
              relatedGameObject.rb.velocity.y = relatedGameObject.rb.velocity.y -
              relatedGameObject.rb.velocity.y;
            }
            else if(!gameObjects.get(i).rb.isKinematic && bouncyness == 0){
              /*GameController.gameObjects.get(i).rb.velocity.y = GameController.gameObjects.get(i).rb.velocity.y -
              GameController.gameObjects.get(i).rb.velocity.y;*/
            }
            
            
            if(bouncyness > 0){
              relatedGameObject.rb.velocity.y *= bouncyness * -1;
            }
            
            //GameController.gameObjects.get(i).rb.velocity.y *= -1;
            //GameController.gameObjects.get(i).rb.velocity.y *= bouncyness * -1;
            //GameController.gameObjects.get(i).rb.velocity.y = 0;
          }
        } else {
          //Trigger
        }
      } else {
        if (gameObjects.get(i).rb.useGravity) {
          //Fall
        }
      }
    }
  }

  void EdgeCollision(){
    //Edge Collision

    //left edge collision
    if (dist(0, transform.position.y, transform.position.x, transform.position.y) < radius && leftEdgeCollision) {

      if (!relatedGameObject.collider.collisionEntered) {
        //println(relatedGameObject.name + "right collision1");
        collisionOrigin.x = 1;
        leftCollision = true;

        if(snapBack){
          //snap back
          relatedGameObject.transform.position.x = 0;
          relatedGameObject.transform.position.x = 0;
        }

        relatedGameObject.collider.collisionEntered = true;
      }
      if (relatedGameObject.rb.velocity.x < 0) {
        if(bouncyness > 0){
          relatedGameObject.rb.velocity.x *= bouncyness * -1;
        }else{
          relatedGameObject.rb.velocity.x -= relatedGameObject.rb.velocity.x;
        }
        
      } else {
        leftCollision = false;
      }
    }

    //right edge collision
    if (dist(width, transform.position.y, transform.position.x, transform.position.y) < radius && rightEdgeCollision) {


      if (!relatedGameObject.collider.collisionEntered) {
        //println(relatedGameObject.name + "left collision1");
        collisionOrigin.x = -1;
        rightCollision = true;

        if(snapBack){
          //snap back
          relatedGameObject.transform.position.x = width - relatedGameObject.transform.scale.x;
          relatedGameObject.transform.position.x = width - relatedGameObject.transform.scale.x;
        }

        relatedGameObject.collider.collisionEntered = true;
      }
      if (relatedGameObject.rb.velocity.x > 0) {
        if(bouncyness > 0){
          relatedGameObject.rb.velocity.x *= bouncyness * -1;
        }else{
          relatedGameObject.rb.velocity.x -= relatedGameObject.rb.velocity.x;
        }
        
      } else {
        rightCollision = false;
      }
    }


    //top edge collision
    if (dist(transform.position.x, 0, transform.position.x, transform.position.y) < radius && topEdgeCollision) {


      if (!relatedGameObject.collider.collisionEntered) {
        //println(relatedGameObject.name + "down collision");
        collisionOrigin.y = 1;
        upCollision = true;

        if(snapBack){
          //snap back
          relatedGameObject.transform.position.y = 0;
          relatedGameObject.transform.position.y = 0;
        }

        relatedGameObject.collider.collisionEntered = true;
        //relatedGameObject.rb.velocity.y -= relatedGameObject.rb.velocity.y;
      }
      if (relatedGameObject.rb.velocity.y < 0) {
        if(bouncyness > 0){
          relatedGameObject.rb.velocity.y *= bouncyness * -1;
        }else{
          relatedGameObject.rb.velocity.y -= relatedGameObject.rb.velocity.y;
        }
        
      } else {
        upCollision = false;
      }
    }

    //bottom edge collision
    if (dist(transform.position.x, height, transform.position.x, transform.position.y) < radius && bottomEdgeCollision) {
      //println("ball");
      println("balllllll down");
      if (!relatedGameObject.collider.collisionEntered) {
        //println(relatedGameObject.name + "up collision");
        collisionOrigin.y = -1;
        downCollision = true;

        if(snapBack){
          //snap back
          relatedGameObject.transform.position.y = height - relatedGameObject.transform.scale.y;
          relatedGameObject.transform.position.y = height - relatedGameObject.transform.scale.y;
        }

        /*for(int i = 0; i < 480; i++){
         println(i);
         relatedGameObject.transform.position.y = height - relatedGameObject.transform.scale.y;
         }*/


        relatedGameObject.collider.collisionEntered = true;
      }
      if (relatedGameObject.rb.velocity.y > 0) {

        if(bouncyness > 0){
          relatedGameObject.rb.velocity.y *= bouncyness * -1;
        }else{
          relatedGameObject.rb.velocity.y -= relatedGameObject.rb.velocity.y;
        //relatedGameObject.transform.position.y = height - relatedGameObject.transform.scale.y;
        }
        
      } else {
        downCollision = false;
      }
    }
  }

  public void Collision() {
    //println("balllllllllllll " + relatedGameObject.collider.bouncyness);

    ObjectCollision();

    EdgeCollision();
    

    if (collisionExit()) {
      collisionEntered = false;
    }
  }
}
