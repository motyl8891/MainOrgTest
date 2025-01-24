public with sharing class soqltest {
    public test40__Invoice__c inv { get; set; }
    public String myinput { get; set; }
    public String myoutput{get;set;}

    public soqltest(ApexPages.StandardController controller) {
        MyMethode();
    }

    public PageReference MyMethode() {
    myoutput =myinput ;
    return null;
    }
}