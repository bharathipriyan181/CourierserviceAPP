
package in.kce.wad.model;

public class Parcel {

    private int id;
    private String senderName;
    private String destination;
    private double weight;
    private double price;

    public Parcel() {
    }

    public Parcel(int id, String senderName,
                  String destination, double weight,
                  double price) {
        this.id = id;
        this.senderName = senderName;
        this.destination = destination;
        this.weight = weight;
        this.price = price;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getSenderName() {
        return senderName;
    }

    public void setSenderName(String senderName) {
        this.senderName = senderName;
    }

    public String getDestination() {
        return destination;
    }

    public void setDestination(String destination) {
        this.destination = destination;
    }

    public double getWeight() {
        return weight;
    }

    public void setWeight(double weight) {
        this.weight = weight;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }
}
