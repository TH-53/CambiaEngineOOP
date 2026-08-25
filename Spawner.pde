public class Spawner extends Component{
    GameObject object;
    ArrayList<GameObject> spawnedObjects = new ArrayList<GameObject>();
    int count = 1;
    int iterationSpeed = 1;

    public Spawner (GameObject object, int count) {
        
    }

    public Spawner (GameObject object, int count, int iterationSpeed) {
        
    }

    public void Spawn(){
        GameObject obj = new GameObject(object.name + "(" + spawnedObjects.size() + ")", object.transform);
        spawnedObjects.add(obj);
    }

}
