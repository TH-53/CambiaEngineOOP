//Recources:
//https://www.youtube.com/watch?v=ajv46BSqcK4
//https://github.com/volfegan/Asteroid_game_with_physics
/*
public class GJK extends Collider {


  public void GJK(GameObject gO1, GameObject gO2) {
    //True if shape s1 and s2 intersect
    //All vectors/Points arer "3D" ([x, y, 0])
    PVector d = sub(new PVector(gO2.transform.position.x - gO2.transform.scale.x *0.5, gO2.transform.position.y - gO2.transform.scale.y *0.5), new PVector(gO1.transform.position.x - gO1.transform.scale.x *0.5, gO1.transform.position.y - gO1.transform.scale.y *0.5));
    d.normalize();
    ArrayList<PVector> simplex = support(gO1, gO2, d);
    d = ORIGIN - simplex[0];
    while (true){
    A = support(gO1, gO2, d);
    if(dot(A, d) < 0)  {
      return false;
    }else  {
      simplex.append(A);
      if(handleSimplex(simplex, d)) {
        return true;
      }
    }
  }
    
    
  }

  def support(GameObject gO1, GameObject gO2, PVector d) {
    return gO1.furthestPoint(d) - gO2.furthestPoint(-d);
  }
  
  /*boolean handleSimplex(simplex, d)  {
    if(simplex.size == 2){
      return lineCase(simplex, d);
    }else  {
      return triangleCase(simplex, d);
    }
  }
  
  boolean lineCase(simplex, d){
    B, A = simplex;
    AB, AO = B - A, ORIGIN - A;
    ABperp = tripleProd(AB, AO, AB);
    d.set(ABperp);
    return false;
  }
  
  boolean triangleCase(simplex, d){
    C, B, A = simplex;
    AB, AC, AO = B - A, C - A, ORIGIN - A;
    ABperp = tripleProd(AC, AB, AB);
    ACperp = tripleProd(AB, AC, AC);
    if( dot(ABperp, AO) > 0){
      //in Region AB
      simplex.remove(C);
      d.set(ABperp);
      return false;
    }else if(dot(ACperp, AO) > 0)  {
      //in Region AC
      simplex.remove(B);
      d.set(ACperp);
      return false;
    }else  {
      return true;
    }
  }*/
//}
