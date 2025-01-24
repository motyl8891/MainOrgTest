public class HelloWorld{
    public static void helloWorld(){
        System.debug(' Hello World');
    }
    public static List<List<SObject>> splitRecords(List<SObject> recordsToSplitList) {
        List<SObject> partOfList = new List<SObject>();
        List<List<SObject>> listWithParts = new List<List<SObject>>();
        recordsToSplitList.sort();
        for(Integer recordsPart = 1;recordsPart < 4; recordsPart++) {
            for (Integer i = (recordsToSplitList.size() / 4) * (recordsPart - 1);i <  (recordsToSplitList.size() / 4) * (recordsPart); i++) {
                partOfList.add(recordsToSplitList[i]);
            }
            if (partOfList.size() != 0) listWithParts.add(partOfList);
            partOfList = new List<SObject>();
        }
        for (Integer i = (recordsToSplitList.size() / 4) * 3;i < recordsToSplitList.size(); i++) {
                partOfList.add(recordsToSplitList[i]);
        }
        if (partOfList.size() != 0) listWithParts.add(partOfList);
        return listWithParts;
    }
}