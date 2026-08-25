public class BoxCollider2D extends Collider {

  //private Transform transform = new Transform();
  public boolean collisionEntered = false;
  private GameObject relatedGameObject;
  public Transform transform = new Transform();
  Transform newTransform = new Transform();
  private GameObject other;
  Vector2 corner = new Vector2(0, 0);

  public String name = "null";

  public boolean isTrigger;
  public boolean active = true;
  private boolean yCollision = false;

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
  public GameObject lastContact = null;

  public float friction = 0;
  public float bouncyness = 0;

  public BoxCollider2D(GameObject relatedGameObject) {
    this.relatedGameObject = relatedGameObject;
    //this.transform = new Transform(relatedGameObject.transform.position.x +transform.position.x, relatedGameObject.transform.position.y +transform.position.y, transform.scale.x*relatedGameObject.transform.scale.x, transform.scale.y*relatedGameObject.transform.scale.y);
    this.transform = new Transform(0, 0, 1, 1);
    corner = new Vector2(relatedGameObject.transform.position.x - relatedGameObject.transform.scale.x/2, relatedGameObject.transform.position.y - relatedGameObject.transform.scale.y/2);
    name = relatedGameObject.name;
    println("box, new, " + name);
  }

  public BoxCollider2D(GameObject relatedGameObject, String name, boolean leftEdgeCollision, boolean rightEdgeCollision, boolean topEdgeCollision, boolean bottomEdgeCollision, float friction, float bouncyness, boolean snapBack, boolean isTrigger) {
    this.relatedGameObject = relatedGameObject;
    //this.transform = new Transform(relatedGameObject.transform.position.x +transform.position.x, relatedGameObject.transform.position.y +transform.position.y, transform.scale.x*relatedGameObject.transform.scale.x, transform.scale.y*relatedGameObject.transform.scale.y);
    this.transform = new Transform(0, 0, 1, 1);
    corner = new Vector2(relatedGameObject.transform.position.x - relatedGameObject.transform.scale.x/2, relatedGameObject.transform.position.y - relatedGameObject.transform.scale.y/2);
    this.leftEdgeCollision = leftEdgeCollision;
    this.rightEdgeCollision = rightEdgeCollision;
    this.topEdgeCollision = topEdgeCollision;
    this.bottomEdgeCollision = bottomEdgeCollision;
    this.snapBack = snapBack;
    this.isTrigger = isTrigger;
    this.friction = friction;
    this.bouncyness = bouncyness;
    println("box, new, " + name);
  }

  public boolean triggerEnter(GameObject other) {
    boolean result = false;
    this.other = other;

    //Vertical Sided Collision
    if (corner.x + relatedGameObject.transform.scale.x + relatedGameObject.rb.velocity.x > other.transform.position.x &&
      corner.x + relatedGameObject.rb.velocity.x < other.transform.position.x + other.transform.scale.x &&
      corner.y + relatedGameObject.transform.scale.y > other.transform.position.y &&
      corner.y < other.transform.position.y + other.transform.scale.y
      && relatedGameObject != other) {

      //Left Side Object Collision
      if (corner.x > other.transform.position.x) {
        if (!collisionEntered) {
          //println(relatedGameObject.name + "right collision1");

          leftCollision = true;
          collisionEntered = true;

          //result = true;
        }
        if (relatedGameObject.rb.velocity.x < 0 || other.rb.velocity.x > 0 /*&& !collisionEntered*/) {
          collisionOrigin.x = 1;
          result = true;
        } else {
          leftCollision = false;
        }
      }


      //Right Side Object Collision
      if (corner.x < other.transform.position.x) {
        if (!relatedGameObject.collider.collisionEntered) {
          //println(relatedGameObject.name + "left collision1");

          rightCollision = true;
          collisionEntered = true;
        }

        if (relatedGameObject.rb.velocity.x > 0 || other.rb.velocity.x < 0 /*&& !collisionEntered*/) {
          collisionOrigin.x = -1;
          result = true;
        } else {
          rightCollision = false;
        }
      }


      //fill(255, 0, 0);
      //rect(relatedGameObject.transform.position.x, relatedGameObject.transform.position.y, 10, 10);

      //snap back
      //other.transform.position.x = relatedGameObject.transform.position.x + other.transform.scale.x;
    } else if (!leftCollision && !rightCollision) {
      //collisionEntered = false;
      //collisionOrigin.x = 0;
    }





    //Horizontal Sided Collision
    if (corner.x + relatedGameObject.transform.scale.x > other.transform.position.x &&
      corner.x < other.transform.position.x + other.transform.scale.x &&
      corner.y + relatedGameObject.transform.scale.y + relatedGameObject.rb.velocity.y > other.transform.position.y &&
      corner.y + relatedGameObject.rb.velocity.y < other.transform.position.y + other.transform.scale.y
      && relatedGameObject != other) {


      //Bottom Side Object Collision
      if (corner.y < other.transform.position.y) {
        if (!relatedGameObject.collider.collisionEntered) {
          //println(relatedGameObject.name + "up collision");

          downCollision = true;
          collisionEntered = true;
        }

        if (relatedGameObject.rb.velocity.y > 0 || other.rb.velocity.y < 0) {
          collisionOrigin.y = -1;
          result = true;
        } else {
          downCollision = false;
        }
      }

      //Top Side Object Collision
      if (corner.y > other.transform.position.y) {
        if (!relatedGameObject.collider.collisionEntered) {
          //println(other.name + "down collision");

          upCollision = true;
          collisionEntered = true;
        }

        if (relatedGameObject.rb.velocity.y < 0 || other.rb.velocity.y > 0) {
          collisionOrigin.y = 1;
          result = true;
        } else {
          upCollision = false;
        }
      }
    }

    return result;
  }

  public boolean collisionEnter(GameObject other) {
    boolean result = false;
    this.other = other;


    if (corner.x + newTransform.scale.x > other.collider.boxCollider.corner.x &&
      corner.x < other.collider.boxCollider.corner.x + other.collider.boxCollider.newTransform.scale.x &&
      corner.y + newTransform.scale.y > other.collider.boxCollider.corner.y &&
      corner.y < other.collider.boxCollider.corner.y + other.collider.boxCollider.newTransform.scale.y
      && relatedGameObject != other) {

        result = true;

      //Horizontal Sided Collision
      //Left Side Object Collision
      if (corner.x > other.collider.boxCollider.corner.x) {
        if (!relatedGameObject.collider.collisionEntered) {
          //println(relatedGameObject.name + "right collision1");

          if (other.collider.type == "circle") {
            if (dist(corner.x, other.collider.circleCollider.transform.position.y,
              other.collider.circleCollider.transform.position.x, other.collider.circleCollider.transform.position.y) < other.collider.circleCollider.radius) {
              println("BC, LS, ball");
              return true;
            } else if (dist(corner.x + newTransform.scale.x, other.collider.circleCollider.transform.position.y,
              other.collider.circleCollider.transform.position.x, other.collider.circleCollider.transform.position.y) < other.collider.circleCollider.radius) {
              println("BC, LS, ball");
              return true;
            }
          }

          leftCollision = true;
          relatedGameObject.collider.collisionEntered = true;
        }
        if (relatedGameObject.rb.velocity.x < 0 /*&& !collisionEntered*/) {
          collisionOrigin.x = 1;
          result = true;
        } else {
          leftCollision = false;
        }
      }


      //Right Side Object Collision
      if (corner.x < other.collider.boxCollider.corner.x) {
        if (!relatedGameObject.collider.collisionEntered) {
          //println(relatedGameObject.name + "left collision1");

          rightCollision = true;


          relatedGameObject.collider.collisionEntered = true;
        }

        if (relatedGameObject.rb.velocity.x > 0 /*&& !collisionEntered*/) {
          collisionOrigin.x = -1;
          result = true;
        } else {
          rightCollision = false;
        }
      }

      //Vertical Sided Collision
      //Bottom Side Object Collision
      if (corner.y < other.collider.boxCollider.corner.y) {
        if (!relatedGameObject.collider.boxCollider.collisionEntered) {
          //println(relatedGameObject.name + "up collision");

          downCollision = true;
          relatedGameObject.collider.boxCollider.collisionEntered = true;
        }

        if (relatedGameObject.rb.velocity.y > 0) {
          collisionOrigin.y = -1;
          result = true;
        } else {
          downCollision = false;
        }
      }

      //Top Side Object Collision
      if (corner.y > other.collider.boxCollider.corner.y) {
        if (!relatedGameObject.collider.boxCollider.collisionEntered) {
          //println(other.name + "down collision");

          upCollision = true;




          relatedGameObject.collider.boxCollider.collisionEntered = true;
        }

        if (relatedGameObject.rb.velocity.y < 0) {
          collisionOrigin.y = 1;
          result = true;
        } else {
          upCollision = false;
        }
      }

      if(other.collider.boxCollider.corner.x < corner.x && other.collider.boxCollider.corner.x + other.collider.boxCollider.newTransform.scale.x > corner.x + newTransform.scale.x){
        if(other.collider.boxCollider.newTransform.position.y > newTransform.position.y){
          collisionOrigin = new Vector2(0, -1);
        }
        if(other.collider.boxCollider.newTransform.position.y < newTransform.position.y){
          collisionOrigin = new Vector2(0, 1);
        }
      }
      if(other.collider.boxCollider.corner.y < corner.y && other.collider.boxCollider.corner.y + other.collider.boxCollider.newTransform.scale.y > corner.y + newTransform.scale.y){
        if(other.collider.boxCollider.newTransform.position.x > newTransform.position.x){
          collisionOrigin = new Vector2(1, 0);
        }
        if(other.collider.boxCollider.newTransform.position.x < newTransform.position.x){
          collisionOrigin = new Vector2(-1, 0);
        }
      }

      //snap back
      //other.transform.position.x = relatedGameObject.transform.position.x + other.transform.scale.x;
    } else if (!leftCollision && !rightCollision) {
      //collisionEntered = false;
      //collisionOrigin.x = 0;
    }


    return result;
  }

  public boolean collisionEnter(Transform other) {
    boolean result = false;
    if (this.corner.x + newTransform.scale.x > other.position.x &&
      this.corner.x < other.position.x &&
      this.corner.y + newTransform.scale.y > other.position.y &&
      this.corner.y < other.position.y) {
      result = true;
    }
    return result;
  }

  public boolean collisionExit() {
    boolean result = false;
    if (relatedGameObject.collider.collisionEntered && !leftCollision && !rightCollision && !upCollision && !downCollision/* &&
     !leftEdgeCollision && !rightEdgeCollision && !upEdgeCollision && !downEdgeCollision*/) {
      result = true;
    }
    return result;
  }

  public boolean collisionExit(GameObject other) {
    boolean result = false;
    if (relatedGameObject.collider.collisionEntered && !collisionEnter(other)) {
      result = true;
    }
    return result;
  }

  void ObjectCollision() {

    for (int i = 0; i < gameObjects.size(); i++) {

      //rect(GameController.gameObjects.get(i).transform.position.x, GameController.gameObjects.get(i).transform.position.y, GameController.gameObjects.get(i).transform.scale.x, GameController.gameObjects.get(i).transform.scale.y);
      if (gameObjects.get(i).active && gameObjects.get(i).collider.active) {
        if (collisionEnter(gameObjects.get(i))) {
          if (!relatedGameObject.collider.isTrigger && !gameObjects.get(i).collider.isTrigger) {
            //Collision
            //relatedGameObject.rb.velocity.x -= relatedGameObject.rb.velocity.x;
            //relatedGameObject.rb.velocity.y -= relatedGameObject.rb.velocity.y;
            lastContact = gameObjects.get(i);


            if (collisionOrigin.x == -1 || collisionOrigin.x == 1) {

              if (!relatedGameObject.rb.isKinematic) {
                if(collisionOrigin.x > 0 && snapBack && relatedGameObject.rb.velocity.x > 0){
                 //snap back to others left side
                 println(relatedGameObject.name + "right collision1");
                 relatedGameObject.transform.position.x = other.collider.boxCollider.newTransform.position.x - other.collider.boxCollider.newTransform.scale.x/2 - newTransform.scale.x/2;
                 relatedGameObject.transform.position.x = other.collider.boxCollider.newTransform.position.x - other.collider.boxCollider.newTransform.scale.x/2 - newTransform.scale.x/2;
                 }else if (collisionOrigin.x < 0 && snapBack && relatedGameObject.rb.velocity.x < 0) {
                 println(relatedGameObject.name + "left collision1");
                 //snap back to others right side   (working)
                 relatedGameObject.transform.position.x = other.collider.boxCollider.newTransform.position.x + other.collider.boxCollider.newTransform.scale.x/2 + newTransform.scale.x/2;
                 relatedGameObject.transform.position.x = other.collider.boxCollider.newTransform.position.x + other.collider.boxCollider.newTransform.scale.x/2 + newTransform.scale.x/2;
                 }
              }
              if(collisionOrigin.x > 0){
                if(relatedGameObject.rb.velocity.x > 0){
                  relatedGameObject.rb.velocity.x = 0;
                }
              }
              if(collisionOrigin.x < 0){
                if(relatedGameObject.rb.velocity.x < 0){
                  relatedGameObject.rb.velocity.x = 0;
                }
              }

              //GameController.gameObjects.get(i).rb.velocity.x -= GameController.gameObjects.get(i).rb.velocity.x;
              /*if (!EngineController.gameObjects.get(i).rb.isKinematic && !relatedGameObject.rb.isKinematic && bouncyness == 0) {
                //println("0");
                EngineController.gameObjects.get(i).rb.velocity.x = EngineController.gameObjects.get(i).rb.velocity.x -
                  EngineController.gameObjects.get(i).rb.velocity.x + relatedGameObject.rb.velocity.x;
                relatedGameObject.rb.velocity.x = relatedGameObject.rb.velocity.x -
                  relatedGameObject.rb.velocity.x + EngineController.gameObjects.get(i).rb.velocity.x;
              } else if (!relatedGameObject.rb.isKinematic && bouncyness == 0) {
                relatedGameObject.rb.velocity.x = relatedGameObject.rb.velocity.x -
                  relatedGameObject.rb.velocity.x;
              } else if (!gameObjects.get(i).rb.isKinematic && bouncyness == 0) {*/
                /*GameController.gameObjects.get(i).rb.velocity.x = GameController.gameObjects.get(i).rb.velocity.x -
                 GameController.gameObjects.get(i).rb.velocity.x;*/
              //}


              if (bouncyness > 0) {
                relatedGameObject.rb.velocity.x *= bouncyness * -1;
              }

              //GameController.gameObjects.get(i).rb.velocity.x *= -1;
              //GameController.gameObjects.get(i).rb.velocity.x *= bouncyness * -1;
              //GameController.gameObjects.get(i).rb.velocity.x = 0;
            }
            if (collisionOrigin.y == -1 || collisionOrigin.y == 1) {
              //GameController.gameObjects.get(i).rb.velocity.y -= GameController.gameObjects.get(i).rb.velocity.y;

              if (!relatedGameObject.rb.isKinematic) {
                if(collisionOrigin.y < 0 && snapBack && relatedGameObject.rb.velocity.y > 0){
                 //snap back to others upper side
                 relatedGameObject.transform.position.y = other.collider.boxCollider.newTransform.position.y - other.collider.boxCollider.newTransform.scale.y/2 - newTransform.scale.y/2;
                 relatedGameObject.transform.position.y = other.collider.boxCollider.newTransform.position.y - other.collider.boxCollider.newTransform.scale.y/2 - newTransform.scale.y/2;
                 
                 }else if (collisionOrigin.y > 0 && snapBack && relatedGameObject.rb.velocity.y < 0) {
                 //snap back to others down side
                 relatedGameObject.transform.position.y = other.collider.boxCollider.newTransform.position.y + other.collider.boxCollider.newTransform.scale.y/2 + newTransform.scale.y/2;
                 relatedGameObject.transform.position.y = other.collider.boxCollider.newTransform.position.y + other.collider.boxCollider.newTransform.scale.y/2 + newTransform.scale.y/2;
                 }
              }
              if(collisionOrigin.y > 0){
                if(relatedGameObject.rb.velocity.y < 0){
                  relatedGameObject.rb.velocity.y = 0;
                }
              }
              if(collisionOrigin.y < 0){
                if(relatedGameObject.rb.velocity.y > 0){
                  relatedGameObject.rb.velocity.y = 0;
                }
              }

              /*if (!relatedGameObject.rb.isKinematic && !gameObjects.get(i).rb.isKinematic && bouncyness == 0) {
                println("0");
                gameObjects.get(i).rb.velocity.y = gameObjects.get(i).rb.velocity.y -
                  gameObjects.get(i).rb.velocity.y + relatedGameObject.rb.velocity.y;
                relatedGameObject.rb.velocity.y = relatedGameObject.rb.velocity.y -
                  relatedGameObject.rb.velocity.y + gameObjects.get(i).rb.velocity.y;
              } else if (!relatedGameObject.rb.isKinematic && bouncyness == 0) {
                relatedGameObject.rb.velocity.y = relatedGameObject.rb.velocity.y -
                  relatedGameObject.rb.velocity.y;
              } else if (!gameObjects.get(i).rb.isKinematic && bouncyness == 0) {*/
                /*GameController.gameObjects.get(i).rb.velocity.y = GameController.gameObjects.get(i).rb.velocity.y -
                 GameController.gameObjects.get(i).rb.velocity.y;*/
              //}


              if (bouncyness > 0) {
                relatedGameObject.rb.velocity.y *= bouncyness * -1;
              }

              //GameController.gameObjects.get(i).rb.velocity.y *= -1;
              //GameController.gameObjects.get(i).rb.velocity.y *= bouncyness * -1;
              //GameController.gameObjects.get(i).rb.velocity.y = 0;
            }
          } else {
            //Trigger
            //println("trigger: " + GameController.gameObjects.get(i).name);
          }
        } else {
          if (gameObjects.get(i).rb.useGravity) {
            //Fall
          }
        }
      }
    }
  }


  void EdgeCollision() {
    //Edge Collision

    //left edge collision
    if (corner.x < 0 && relatedGameObject.collider.leftEdgeCollision) {

      if (!relatedGameObject.collider.collisionEntered) {
        //println(relatedGameObject.name + "right collision1");
        collisionOrigin.x = 1;
        leftCollision = true;

        if (snapBack) {
          //snap back
          relatedGameObject.transform.position.x = relatedGameObject.transform.scale.x/2;
          relatedGameObject.transform.position.x = relatedGameObject.transform.scale.x/2;
        }

        relatedGameObject.collider.collisionEntered = true;
      }
      if (relatedGameObject.rb.velocity.x < 0) {
        if (bouncyness > 0) {
          relatedGameObject.rb.velocity.x *= bouncyness * -1;
        } else if (relatedGameObject.rb.velocity.x < 0) {
          relatedGameObject.rb.velocity.x -= relatedGameObject.rb.velocity.x;
        }
      } else {
        leftCollision = false;
      }
    }

    //right edge collision
    if (corner.x + relatedGameObject.transform.scale.x > width && relatedGameObject.collider.rightEdgeCollision) {

      if (!relatedGameObject.collider.collisionEntered) {
        //println(relatedGameObject.name + "left collision1");
        collisionOrigin.x = -1;
        rightCollision = true;

        if (snapBack) {
          //snap back
          relatedGameObject.transform.position.x = width - relatedGameObject.transform.scale.x/2;
          relatedGameObject.transform.position.x = width - relatedGameObject.transform.scale.x/2;
        }

        relatedGameObject.collider.collisionEntered = true;
      }
      if (relatedGameObject.rb.velocity.x > 0) {
        if (bouncyness > 0) {
          relatedGameObject.rb.velocity.x *= bouncyness * -1;
        } else if (relatedGameObject.rb.velocity.x > 0) {
          relatedGameObject.rb.velocity.x -= relatedGameObject.rb.velocity.x;
        }
      } else {
        rightCollision = false;
      }
    }


    //top edge collision
    if (corner.y < 0 && relatedGameObject.collider.topEdgeCollision) {


      if (!relatedGameObject.collider.collisionEntered) {
        //println(relatedGameObject.name + "down collision");
        collisionOrigin.y = 1;
        upCollision = true;

        if (snapBack) {
          //snap back
          relatedGameObject.transform.position.y = relatedGameObject.transform.scale.y/2;
          relatedGameObject.transform.position.y = relatedGameObject.transform.scale.y/2;
        }

        relatedGameObject.collider.collisionEntered = true;
        //relatedGameObject.rb.velocity.y -= relatedGameObject.rb.velocity.y;
      }
      if (relatedGameObject.rb.velocity.y < 0) {
        if (bouncyness > 0) {
          relatedGameObject.rb.velocity.y *= bouncyness * -1;
        } else if (relatedGameObject.rb.velocity.y < 0) {
          relatedGameObject.rb.velocity.y -= relatedGameObject.rb.velocity.y;
        }
      } else {
        upCollision = false;
      }
    }

    //bottom edge collision
    if (corner.y + relatedGameObject.transform.scale.y > height && relatedGameObject.collider.bottomEdgeCollision) {

      if (!relatedGameObject.collider.collisionEntered) {
        //println(relatedGameObject.name + "up collision");
        collisionOrigin.y = -1;
        downCollision = true;

        if (snapBack) {
          //snap back
          relatedGameObject.transform.position.y = height - relatedGameObject.transform.scale.y/2;
          relatedGameObject.transform.position.y = height - relatedGameObject.transform.scale.y/2;
        }

        /*for(int i = 0; i < 480; i++){
         println(i);
         relatedGameObject.transform.position.y = height - relatedGameObject.transform.scale.y;
         }*/


        relatedGameObject.collider.collisionEntered = true;
      }
      if (relatedGameObject.rb.velocity.y > 0) {
        //println("b: " + bouncyness);
        if (bouncyness > 0) {
          relatedGameObject.rb.velocity.y *= bouncyness * -1;
          //print("0");
        } else if (relatedGameObject.rb.velocity.y > 0) {
          relatedGameObject.rb.velocity.y -= relatedGameObject.rb.velocity.y;
          //print("1");
          //relatedGameObject.transform.position.y = height - relatedGameObject.transform.scale.y;
        }
      } else {
        downCollision = false;
      }
    }
  }

  public void Collision() {
    //println(object.collider.bouncyness);
    //println("rGO: " + relatedGameObject.name);
    newTransform = new Transform(relatedGameObject.transform.position.x +transform.position.x, relatedGameObject.transform.position.y +transform.position.y, transform.scale.x*relatedGameObject.transform.scale.x, transform.scale.y*relatedGameObject.transform.scale.y);
    corner = new Vector2(newTransform.position.x - newTransform.scale.x/2, newTransform.position.y - newTransform.scale.y/2);

    /*fill(255, 0, 0);
    rect(newTransform.position.x, newTransform.position.y,
      newTransform.scale.x, newTransform.scale.y);*/
    ObjectCollision();

    EdgeCollision();


    if (collisionExit()) {
      relatedGameObject.collider.collisionEntered = false;
    }
  }
}
