/**
 * Created by Slawek on 10.07.2016.
 */

    global class PaymentSchedulerClientDaily implements Schedulable {
        global void execute(SchedulableContext SC) {
           try { 
               insert PaymentSchedulerServices.makeClientPayments(PaymentSchedulerServices.countClientPayment(date.today().addDays(-1)),date.today().addDays(-1));
           } catch(exception e) {}
        }
    }