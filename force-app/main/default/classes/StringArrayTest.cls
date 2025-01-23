Public class StringArrayTest {
    public static List<String> generateStringArray(Integer param) {
        List<String> newParamList = new List<String>();       
        for(Integer i = 0; i < param; i++) {
            newParamList.add('Test ' + String.valueOf(i));
        }       
        return newParamList;
    }
}