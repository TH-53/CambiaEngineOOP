public class Player extends Component {

  GameObject gameObject;
  boolean canJump;

  public Player(GameObject gameObject) {
    this.gameObject = gameObject;
  }

  public void Start() {
  }

  public void Update() {

    if (keyPressed) {
      //println(gameObject.collider.collisionEntered);
      //println(gameObject.collider.yCollision);
      
      if(gameController.state == gameController.TOP){
        if(input.Up){
          gameObject.rb.velocity.y += -0.5;
          //println("UP");
        }
        if(input.Down){
          gameObject.rb.velocity.y += 0.5;
           //println("DOWN");
        }
      }
      if(input.Right){
        gameObject.rb.velocity.x += 0.5;
         //println("RIGHT");
      }
      if(input.Left){
        gameObject.rb.velocity.x += -0.5;
         //println("LEFT");
      }
      if(gameController.state == gameController.SIDE){
          if(input.Jump){
            if(canJump){
              canJump = false;
              gameObject.rb.velocity.y += -9;
            }
            /*boolean jump = false;
            println("JumpButton");
            for(GameObject gO : gameObjects){
              println("J0");
              if(gO.tags.contains("ground")){
                println("J1");
                if(gO.collider.boxCollider.lastContact != null){
                  println("J2");
                  if(gO.collider.boxCollider.lastContact.tags.contains("player")){
                    println("Jump!");
                    gameObject.rb.velocity.y += 3;
                  }
                }
              }
            }*/
          }
        }

      
      /*if (key == 'w'/* && gameObject.collider.collisionEntered*//*) {
          gameObject.rb.velocity.y -= 1;
        }
        if (key == 'd') {
          gameObject.rb.velocity.x += 1;
        }
        if (key == 'a') {
          gameObject.rb.velocity.x -= 1;
        }  
        if (key == 's') {
          gameObject.rb.velocity.y += 1;
        }*/
        
      
      if (keyCode == ENTER) {
          gameObject.rb.velocity.x = 0;
          gameObject.rb.velocity.y = 0;
          gameObject.transform.position.x = 50;
          gameObject.transform.position.y = 450;
        }
    }
    for(GameObject gO : gameObjects){
        if(gameObject.collider.boxCollider.collisionEnter(gO)){
          if(gO.tags.contains("ground")){
            canJump = true;
          }
        }
     
    }

  }

  void KeyPress(String input) {
    /*println(input);
    if (input.equals("w")/* && gameObject.collider.collisionEntered*//*) {
          gameObject.rb.velocity.y -= 1;
        }
        if (input.equals("d")) {
          gameObject.rb.velocity.x += 1;
        }
        if (input.equals("a")) {
          gameObject.rb.velocity.x -= 1;
        }  
        if (input.equals("s")) {
          gameObject.rb.velocity.y += 1;
        }*/

  }
}
