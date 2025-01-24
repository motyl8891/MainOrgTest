/**
 * Created by Slawek on 10.07.2016.
 */

    global class PaymentSchedulerFirstHalfOfMonth implements Schedulable {
        global void execute(SchedulableContext SC) {
           try { 
               insert PaymentSchedulerServices.makePayments(PaymentSchedulerServices.countPayment(Date.today().toStartOfMonth(),Date.today().toStartOfMonth().addDays(14)),Date.today().toStartOfMonth(),Date.today().toStartOfMonth().addDays(14));
           } catch(Exception e) {}
        }
    }