Public class BigDonor {
    public DonorType dType {get; set;}
    public Double DonationAmount {get; set;}
    public String Donat {get; set;}
    public String Name {
        get {return Name;}
        set {Name = value;}
    }
    /////////////
    List<sObject> slaweksList = new List<sObject>();
    List<String> someStringList = new List<String>(); 
    //constructorkkkxkcvxvsx
    public BigDonor(String inName) {
        Name = inName; 
    }
}