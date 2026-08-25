public class Category {

  public String name = "none";
  public ArrayList<GameObject> content = new ArrayList<GameObject>();
  public boolean active = true;

  public Category(String name) {
    this.name = name;
    categorys.add(this);
  }

  public Category(String name, ArrayList<GameObject> content) {
    this.name = name;
    //Checking if a gO is already categorized
    if (categorys.size() > 0) {
      for (Category category : categorys) {
        for (GameObject gO : content) {
          if (!category.contains(gO)) {
            this.content.add(gO);
          }
        }
      }
    }else{
        this.content = content;
    }
    categorys.add(this);
  }

  public void Add(GameObject gO) {
    //Checking if gO is already categorized
    for (Category category : categorys) {
      if (category.contains(gO)) {
        return;
      }
    }
    gO.active = active;
    content.add(gO);
  }

  public void Remove(GameObject gO) {
    content.remove(gO);
  }

  public void Delete() {
    content.clear();
    categorys.remove(this);
  }

  public void active(boolean active){
    this.active = active;
    for(GameObject gO : content){
        gO.active = active;
    }
  }

  public boolean contains(GameObject gO) {
    return content.contains(gO);
  }
}
