public class Rigidbody2D {

  private float vx = 0;
  private float vy = 0;
  private GameObject relatedGameObject;


  public Vector2 velocity = new Vector2(vx, vy);
  public Vector2 angularVelocity = new Vector2(vx, vy);
  public boolean useGravity = true;
  public boolean isKinematic = false;
  public float gravityScale = 1;
  public float airFriction = 0.5;
  public boolean freezeRotation;


  public Rigidbody2D(GameObject relatedGameObject) {
    this.relatedGameObject = relatedGameObject;
  }


  public void Physic() {
    //Gravity
    if (useGravity) {
      velocity.y += gravityScale;
    }

    //Friction
    if(relatedGameObject.collider.collisionEntered && relatedGameObject.collider.friction != 0)  {
        velocity.x *= ((relatedGameObject.collider.friction / 10) - 1) * -1;
        velocity.y *= ((relatedGameObject.collider.friction / 10) - 1) * -1;
    }else if(airFriction != 0) {
        /*velocity.x *= ((airFriction / 10) - 1) * -1;
        velocity.y *= ((airFriction / 10) - 1) * -1;*/
        if(velocity.x > 0){
          velocity.x += airFriction * -1;
          if(velocity.x > 0 && velocity.x < 0.3f){
            velocity.x = 0;
          }
        }else if (velocity.x < 0) {
          velocity.x += airFriction;
          if(velocity.x < 0 && velocity.x > -0.3f){
            velocity.x = 0;
          }
        }
        if(velocity.y > 0){
          velocity.y += airFriction * -1;
          if(velocity.y > 0 && velocity.y < 0.3f){
            velocity.y = 0;
          }
        }else if (velocity.y < 0) {
          velocity.y += airFriction;
          if(velocity.y < 0 && velocity.y > -0.3f){
            velocity.y = 0;
          }
        }
    }
    

  }
}
