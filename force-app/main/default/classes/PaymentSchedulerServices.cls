public class PaymentSchedulerServices {
        public final static List<RecordType> PAYMENT_RECORDTYPE = [ SELECT DeveloperName FROM RecordType WHERE DeveloperName IN ('EmployeePayment','ClientPayment')];
        public static Map<Id,MoneyAndJobsDone> countPayment(Date startDate, Date endDate) {
            delete [SELECT Id FROM test40__Payment__c WHERE test40__From__c =:startDate AND RecordTypeId =:getRecordTypeId('EmployeePayment')];
            Map<Id,Test40__Job__c> jobsMap = new Map<Id,Test40__Job__c>([SELECT test40__Employee_Amount__c FROM Test40__Job__c WHERE test40__Status__c = 'Executed' AND test40__Execute_Date__c >=:startDate AND test40__Execute_Date__c <=:endDate]);
            Map<Id,test40__JobEmployee__c> jobEmployeesList = new Map<Id,test40__JobEmployee__c>([SELECT test40__Employee__c, Test40__Job__c FROM test40__JobEmployee__c WHERE Test40__Job__c IN: jobsMap.keySet()]);
            List<Id> EmployeeIdsList = new List<Id>();
            for(test40__JobEmployee__c jobEmployee : jobEmployeesList.values()) {
                EmployeeIdsList.add(jobEmployee.Employee__c); 
            }
            for(test40__JobEmployee__c jobEmployee : jobEmployeesList.values()) {
                EmployeeIdsList.add(jobEmployee.Employee__c); 
            }
            Map<Id,MoneyAndJobsDone > employeeWithMoney = new Map<Id,MoneyAndJobsDone >();
            List<test40__Employee__c> employeesList = [SELECT Id FROM test40__Employee__c WHERE Id IN: EmployeeIdsList];
            MoneyAndJobsDone moneyAndJobs = new MoneyAndJobsDone();
            for(test40__JobEmployee__c jobEmployee : jobEmployeesList.values()) {
                if(employeeWithMoney.containsKey(jobEmployee.test40__Employee__c)) {
                    moneyAndJobs = employeeWithMoney.get(jobEmployee.test40__Employee__c);
                    moneyAndJobs.amountOfExecutedJobs += 1;
                    moneyAndJobs.AmountOfMoney += jobsMap.get(jobEmployee.Test40__Job__c).test40__Employee_Amount__c;
                    employeeWithMoney.put(jobEmployee.test40__Employee__c, moneyAndJobs);
                    moneyAndJobs = new MoneyAndJobsDone();
                } else {
                    moneyAndJobs.amountOfExecutedJobs = 1;
                    moneyAndJobs.AmountOfMoney = jobsMap.get(jobEmployee.Test40__Job__c).test40__Employee_Amount__c;
                    employeeWithMoney.put(jobEmployee.test40__Employee__c, moneyAndJobs);
                    moneyAndJobs = new MoneyAndJobsDone();
                }
            }
            return employeeWithMoney;
        }

        public class MoneyAndJobsDone {
            public Integer amountOfExecutedJobs { get; set; }
            public Decimal AmountOfMoney { get; set; }
        }
        
        public static List<Test40__Payment__c> makePayments(Map<Id,MoneyAndJobsDone> employeesWithMoney, Date startDate, Date endDate){
            List<Test40__Payment__c> paymentsList = new List<Test40__Payment__c>();
            Test40__Payment__c payment = new Test40__Payment__c();
            for(Id employeeId: employeesWithMoney.keySet()) {
                payment.RecordTypeId = getRecordTypeId('EmployeePayment');
                payment.test40__Employee__c = employeeId; 
                payment.test40__Amount__c = employeesWithMoney.get(employeeId).AmountOfMoney;
                payment.test40__Amount_of_Jobs_Done__c = employeesWithMoney.get(employeeId).amountOfExecutedJobs;
                payment.test40__From__c = startDate;
                payment.test40__To__c = endDate;
                paymentsList.add(payment);               
                payment = new Test40__Payment__c();
            }
            return paymentsList;
        }
        
        public static Map<Id,MoneyAndJobsDone> countClientPayment(Date jobDate) {
            delete [SELECT Id FROM test40__Payment__c WHERE test40__Date__c =:jobDate AND RecordTypeId =:getRecordTypeId('ClientPayment')];
            Map<Id,Test40__Job__c> jobsMap = new Map<Id,Test40__Job__c>([SELECT test40__Total_cost__c, test40__JobAdvertise__r.test40__Contact__c,test40__Employee_Amount__c,test40__Company_Amount__c,test40__Amount_of_Cleaning_Persons__c FROM Test40__Job__c WHERE test40__Status__c = 'Executed' AND test40__Execute_Date__c =:jobDate]);
            List<Id> EmployeeIdsList = new List<Id>();
            Map<Id,MoneyAndJobsDone> employeeWithMoney = new Map<Id,MoneyAndJobsDone>();
            MoneyAndJobsDone moneyAndJobs = new MoneyAndJobsDone();
            System.debug(jobsMap);
            if(!jobsMap.isEmpty()) {
                for(Test40__Job__c job : jobsMap.values()) {
                    if(employeeWithMoney.containsKey(job.Id)) {
                        moneyAndJobs = employeeWithMoney.get(job.test40__JobAdvertise__r.test40__Contact__c);
                        moneyAndJobs.amountOfExecutedJobs += 1;
                        moneyAndJobs.AmountOfMoney += jobsMap.get(job.Id).test40__Total_cost__c;
                        employeeWithMoney.put(job.test40__JobAdvertise__r.test40__Contact__c, moneyAndJobs);
                        moneyAndJobs = new MoneyAndJobsDone();
                    } else {
                        moneyAndJobs.amountOfExecutedJobs = 1;
                        moneyAndJobs.AmountOfMoney = jobsMap.get(job.Id).test40__Total_cost__c;
                        employeeWithMoney.put(job.test40__JobAdvertise__r.test40__Contact__c, moneyAndJobs);
                        moneyAndJobs = new MoneyAndJobsDone();
                    }
                }
            }
            return employeeWithMoney;
        }
        
        public static Id getRecordTypeId(String recordTypeName) {
            for(RecordType paymentRecordType : PAYMENT_RECORDTYPE) if(paymentRecordType.DeveloperName == recordTypeName) return paymentRecordType.Id;
            return null;
        } 
        
        public static List<Test40__Payment__c> makeClientPayments(Map<Id,MoneyAndJobsDone> employeesWithMoney, Date jobsDay){
            List<Test40__Payment__c> paymentsList = new List<Test40__Payment__c>();
            Test40__Payment__c payment = new Test40__Payment__c();
            for(Id clientId : employeesWithMoney.keySet()) {
                payment.RecordTypeId = getRecordTypeId('ClientPayment');
                payment.test40__Client__c= clientId; 
                payment.test40__Amount__c = employeesWithMoney.get(clientId).AmountOfMoney;
                payment.test40__Amount_of_Jobs_Done__c = employeesWithMoney.get(clientId).amountOfExecutedJobs;
                payment.test40__Date__c = jobsDay;
                paymentsList.add(payment);               
                payment = new Test40__Payment__c();
            }
            return paymentsList;
        }      
}