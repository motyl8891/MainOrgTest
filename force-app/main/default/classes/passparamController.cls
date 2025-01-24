public with sharing class passparamController {
    public Date myinput2 { get; set; }
    public Date myinput { get; set; }
    public Integer myoutput{get;set;}
    public Integer myoutput2{get;set;}
    public Integer leftBorder{get;set;}
    public Integer RightBorder{get;set;}
    public Integer Center{get;set;}

    public String getContact() {
        return null;
    }

    public PageReference MyMethode() {
        if(myinput<myinput2) {
            leftBorder =7- Math.abs(myinput.daysBetween(myinput.toStartOfWeek()));
            RightBorder = Math.abs(myinput2.daysBetween(myinput2.toStartOfWeek()));
            Center =(myinput.daysBetween(myinput2))-(leftBorder +RightBorder );
            if(leftBorder ==0) {}
            if(leftBorder !=0) {}
            //myoutput2 =myinput.daysBetween(myinput2);
            //myinput.toStartOfWeek()-2;
        }
        return null;
    }
}