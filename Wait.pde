public class Wait{
    float startTime;
    float waitTime;
    public String string;

    String id = "none";

    public Wait (float waitTime, String id) {
        startTime = millis();
        this.waitTime = waitTime;
        this.id = id;
        waitJobs.add(this);
    }

}
