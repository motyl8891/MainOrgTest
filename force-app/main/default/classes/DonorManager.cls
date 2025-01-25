public class DonorManager
{
    private Integer m_DonorCount;
    public Integer DonorCount {
        get{return m_DonorCount;}
        set{m_DonorCount = value;}
    }
    public final static Double Threshold = 500;
    public BigDonor RetrieveBigDonor() {
        BigDonor d = new BigDonor('Richard');
        d.Name = 'Richard';
        d.dType = DonorType.Individual;
        d.DonationAmount = 300;
        return d;      
    }
    public String CreateArray() {
        String[] sArr = new String[3];
        sArr[0] = 'Hallo Array';
        String s = String.valueOf(sArr.size());
        return s;
    }
    public String CreateList() {
        List<BigDonor> donors = new List<BigDonor>();
        BigDonor d1 = new BigDonor('Aaron');
        donors.add(d1);
        BigDonor d2 = new BigDonor('Fritz');
        donors.add(d2);
        String s = String.valueOf(donors.size());
        donors.remove(0);
        return s;
    }
    public String CreateSet() {
        Set <Candidate__c> candidates = new Set <Candidate__c>();
        Candidate__c c1 = new Candidate__c();
        c1.Name = 'Aaron';
        candidates.add(c1);
        Candidate__c c2 = new Candidate__c();
        c1.Name = 'Fritz';
        candidates.add(c2);
        String s = String.valueOf(candidates.size());
        return s;
    }

    public String CreateMap() {
        Map<String,BigDonor> donorMap = new Map <String,BigDonor>();
        BigDonor d1 = new BigDonor('Richard');
        d1.dType= DonorType.Individual;
        d1.DonationAmount = 200;
        donorMap.put('RS', d1);
        BigDonor d2 = new BigDonor('Megan');
        d2.dType= DonorType.Individual;
        d2.DonationAmount = 200;
        donorMap.put('MR', d2);
        String s = String.valueOf(donorMap.values().size());
        return s;
    }

    public String CreateCandidateList() {
        List <Candidate__c> candidates = new List <Candidate__c>();
        Candidate__c c1 = new Candidate__c();
        c1.Name = 'Aaron';
        c1.test40__Hometown__c = 'Seatle';
        candidates.add(c1);
        Candidate__c c2 = new Candidate__c();
        c2.Name = 'Fritz';
        c2.test40__Hometown__c = 'New Jersey';
        candidates.add(c2);
        try {
            insert candidates;
        } catch(DmlException e1) {}
        for(Candidate__c c3:candidates) {
            c3.test40__Hometown__c = 'Semi Valley';
        }
        Database.SaveResult[] resoults = Database.update(candidates,false);
        String s = String.valueOf(candidates.size());
        return s;
    }
    public void DeleteCandidates() {
        Candidate__c[] candidates = [
            SELECT Name
            FROM Candidate__c
        ];
        delete candidates;
    }
}