public class ShapeCollider extends Collider {

  public boolean collisionEntered = false;
  private GameObject relatedGameObject;
  private GameObject other;
  private ArrayList<PVector> relatedVertices;
  private ArrayList<PVector> otherVertices;

  public boolean isTrigger;
  public boolean active;
  private boolean yCollision = false;

  public Vector2 collisionOrigin = new Vector2(0, 0);
  private boolean leftSideCollision = false;
  private boolean rightSideCollision = false;
  private boolean upSideCollision = false;
  private boolean downSideCollision = false;

  public float friction = 0;
  public float bouncyness = 0;

  public ShapeCollider(GameObject relatedGameObject) {
    this.relatedGameObject = relatedGameObject;
    //transform = relatedGameObject.transform;
    for(int i = 0; i < relatedGameObject.shape.getVertexCount(); i++) {
      relatedVertices.add(relatedGameObject.shape.getVertex(i));
    }
    
  }


  public boolean collisionEnter(GameObject other) {
    boolean result = false;
    for(int i = 0; i < other.shape.getVertexCount(); i++) {
      otherVertices.add(other.shape.getVertex(i));
    }

    if(gjk_detectCollision(relatedVertices, otherVertices)){
      
      result = true;
    }
    return result;
  }

  public void Collision() {
    for (int i = 0; i < gameObjects.size(); i++) {
      if(!gameObjects.get(i).collider.isTrigger && collisionEnter(gameObjects.get(i))){
        relatedGameObject.transform.position = new Vector2(0, 0);
        relatedGameObject.rb.velocity = new Vector2(0, 0);
      }


    }
    
  }
}
