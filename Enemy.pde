public class Enemy extends Component{

    public GameObject relatedGameObject;
    public boolean weakHead = true;
    public boolean makeDamage = true;
    public boolean damageOnHead = false;

    public float speed = 5;

    public Enemy(GameObject relatedGameObject){
        this.relatedGameObject = relatedGameObject;
    }

    public void Update(){
        relatedGameObject.rb.velocity.x -= speed;
    }
}