public with sharing class TestController2 {
    public Integer showvalue { get; set; }
    public Integer input1{get;set;}

    public void showvalue2() {
        showvalue = input1;
    }
}