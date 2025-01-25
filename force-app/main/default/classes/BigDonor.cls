public class BigDonor {
    public DonorType dType {get; set;}
    public Double DonationAmount {get; set;}
    public String Donat {get; set;}
    public String Name {
        get {return Name;}
        set {Name = value;}
    }
    /////////////
    List<SObject> slaweksList = new List<SObject>();
    List<String> someStringList = new List<String>(); 
    //constructorkkkxkcvxvsx
    public BigDonor(String inName) {
        Name = inName; 
    }
}