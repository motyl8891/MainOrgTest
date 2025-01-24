/**
 * Created by Slawek on 10.07.2016.
 */

    global class PaymentSchedulerClientDaily implements Schedulable {
        global void execute(SchedulableContext SC) {
           try { 
               insert PaymentSchedulerServices.makeClientPayments(PaymentSchedulerServices.countClientPayment(Date.today().addDays(-1)),Date.today().addDays(-1));
           } catch(Exception e) {}
        }
    }