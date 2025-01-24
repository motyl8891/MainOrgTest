@RestResource(UrlMapping='/Account/*')
global class RestApiSample {
    global class ETResponse {
        public Integer Status {get; set;}
        public Integer resolvedTokenCount {get; set;}
        public Integer unresolvedTokenCount  {get; set;}
        public List<Token> unresolvedTokens {get; set;}
        public List<Token> resolvedTokens {get; set;}
    }
    
    global class Token {
        public String token {get; set;}
        public String tokenValue  {get; set;}
        public List<Attribute> attributes  {get; set;}
    }
    
    global class Attribute {
        public String name {get; set;}
        public String value {get; set;}
    }
    
    @HttpPost
    global static ETResponse doPost(String token) {
        Contact contact = [SELECT Email FROM Contact][0];
        Map<String, String> attributes = new Map<String, String>();
        ETResponse response = new ETResponse();
        Token testToken = new Token();
        Attribute attribute = new Attribute();
        attribute.name = 'FirstName';
        attribute.value = 'Slawek';
        testToken.token = '123email@email.pl';
        testToken.attributes = new List<Attribute>();
        testToken.attributes.add(attribute);
        testToken.tokenValue = 'slawekgolabek@gmail.com';
        response.Status = 200;
        response.resolvedTokenCount = 1;
        response.unresolvedTokenCount = 0;
        response.resolvedTokens = new List<Token>();
        response.resolvedTokens.add(testToken);
        response.unresolvedTokens = new List<Token>();
        return response;
    }
    
    @HttpGet
    global static Account doGet() {
        RestRequest req = RestContext.request;
        RestResponse res = RestContext.response;
        String accountId = req.requestURI.substring(req.requestURI.lastIndexOf('/')+1);
        Account result = [SELECT Id, Name, Phone, Website FROM Account WHERE Id = :accountId];
        return result;
    }
}