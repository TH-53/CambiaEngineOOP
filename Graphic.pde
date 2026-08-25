public class Graphic {

    PImage img = loadImage("None.png");
    Transform transform = new Transform();

    public Graphic (PImage img, Transform transform) {
        this.img = img;
        this.transform = transform;
    }

    public void Update(){
        image(img, transform.position.x, transform.position.y, transform.scale.x, transform.scale.y);
    }

}
