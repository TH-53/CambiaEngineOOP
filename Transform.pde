public class Transform {

  public Vector2 position;
  public Vector2 rotation;
  public Vector2 scale;

  public Transform(Vector2 position, Vector2 rotation, Vector2 scale) {
    this.position = position;
    this.rotation = rotation;
    this.scale = scale;
  }
  
  public Transform() {
    this.position = new Vector2(0, 0);
    this.rotation = new Vector2(0, 0);
    this.scale = new Vector2(10, 10);
  }
  
  public Transform(float x, float y, float sx, float sy) {
    this.position = new Vector2(x, y);
    this.rotation = new Vector2(0, 0);
    this.scale = new Vector2(sx, sy);
  }

  public Vector2 GetPosition() {

    return position;
  }

  public void SetPosition(Vector2 position) {

    this.position = position;
  }

  public Vector2 GetRotation() {

    return rotation;
  }

  public void SetRotation(Vector2 rotation) {

    this.rotation = rotation;
  }

  public Vector2 GetScale() {

    return scale;
  }

  public void SetScale(Vector2 scale) {

    this.scale = scale;
  }
}
