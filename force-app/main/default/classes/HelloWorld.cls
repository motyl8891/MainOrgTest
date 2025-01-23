public class HelloWorld{
    public static void helloWorld(){
        System.debug(' Hello World');
    }
    public static List<List<sObject>> splitRecords(List<sObject> recordsToSplitList) {
        List<sObject> partOfList = new List<sObject>();
        List<List<sObject>> listWithParts = new List<List<sObject>>();
        recordsToSplitList.sort();
        for(Integer recordsPart = 1;recordsPart < 4; recordsPart++) {
            for (Integer i = (recordsToSplitList.size() / 4) * (recordsPart - 1);i <  (recordsToSplitList.size() / 4) * (recordsPart); i++) {
                partOfList.add(recordsToSplitList[i]);
            }
            if (partOfList.size() != 0) listWithParts.add(partOfList);
            partOfList = new List<sObject>();
        }
        for (Integer i = (recordsToSplitList.size() / 4) * 3;i < recordsToSplitList.size(); i++) {
                partOfList.add(recordsToSplitList[i]);
        }
        if (partOfList.size() != 0) listWithParts.add(partOfList);
        return listWithParts;
    }
}